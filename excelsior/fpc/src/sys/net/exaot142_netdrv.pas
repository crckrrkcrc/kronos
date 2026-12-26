unit ExAot142_netdrv;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from net/netdrv.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init142(var Image: TCodeModule);
procedure Run142(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init142(var Image: TCodeModule);
  const DataBytes: array[0..39] of Byte = (
    110,101,116,100,114,118,0,0,38,1,0,0,96,0,0,0,40,0,0,0,216,0,0,0,24,0,0,0,32,0,0,0,
    2,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'netdrv'; Path := Name+'.pas';
    Pool := 2; Procs := 6; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 8; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 0;
    Imports[1].Target := 56;
    Imports[2].Target := 141;
  end end;

procedure Run142(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B24;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      24: goto B24;
    else D.Trap('invalid continuation') end;
  B24:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 144;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B32, B36, B39;
  var v1: LongInt;
  begin
    case PC of
      32: goto B32;
      36: goto B36;
      39: goto B39;
    else D.Trap('invalid continuation') end;
  B32:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 36;
    D.Invoke(D.Target(3),12);
    Exit;
  B36:
    PC := 39;
    D.Invoke(D.Target(3),7);
    Exit;
  B39:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B40, B48, B52, B57, B58, B61, B63, B70, B76, B82, B84, B92, B93;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      40: goto B40;
      48: goto B48;
      52: goto B52;
      57: goto B57;
      58: goto B58;
      61: goto B61;
      63: goto B63;
      70: goto B70;
      76: goto B76;
      82: goto B82;
      84: goto B84;
      92: goto B92;
      93: goto B93;
    else D.Trap('invalid continuation') end;
  B40:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    PC := 48;
    D.Invoke(D.Target(3),6);
    Exit;
  B48:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 52;
    D.Invoke(D.Target(3),15);
    Exit;
  B52:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(61); goto B61 end else begin D.Step(57); goto B57 end;
  B57:
    PC := 58;
    D.Enter(5,D.Frame^);
    Exit;
  B58:
    D.ResultWord(144);
    D.ReturnFrame();
    Exit;
  B61:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(63); goto B63 end;
  B63:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(84); goto B84 end else begin D.Step(70); goto B70 end;
  B70:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 76;
    D.Invoke(D.Target(1),20);
    Exit;
  B76:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,4);
    D.Words[D.Check(Int64(v1)+10)] := v2;
    PC := 82;
    D.Enter(5,D.Frame^);
    Exit;
  B82:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B84:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(63); goto B63 end else begin D.Step(92); goto B92 end;
  B92:
    PC := 93;
    D.Enter(5,D.Frame^);
    Exit;
  B93:
    D.ResultWord(144);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B96, B112, B115, B118, B124, B126, B129, B132, B143, B145, B153, B154, B157, B165, B171, B176, B177, B180, B207, B211, B214;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      96: goto B96;
      112: goto B112;
      115: goto B115;
      118: goto B118;
      124: goto B124;
      126: goto B126;
      129: goto B129;
      132: goto B132;
      143: goto B143;
      145: goto B145;
      153: goto B153;
      154: goto B154;
      157: goto B157;
      165: goto B165;
      171: goto B171;
      176: goto B176;
      177: goto B177;
      180: goto B180;
      207: goto B207;
      211: goto B211;
      214: goto B214;
    else D.Trap('invalid continuation') end;
  B96:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v6 > 31);
    if v7=0 then begin D.Step(115); goto B115 end else begin D.Step(112); goto B112 end;
  B112:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B115:
    PC := 118;
    D.Invoke(D.Target(3),6);
    Exit;
  B118:
    v1 := -(1);
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 124;
    D.Invoke(D.Target(3),16);
    Exit;
  B124:
    v1 := D.Argument();
    if v1=0 then begin D.Step(132); goto B132 end else begin D.Step(126); goto B126 end;
  B126:
    PC := 129;
    D.Invoke(D.Target(3),7);
    Exit;
  B129:
    D.ResultWord(134);
    D.ReturnFrame();
    Exit;
  B132:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(165); goto B165 end else begin D.Step(143); goto B143 end;
  B143:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(145); goto B145 end;
  B145:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(157); goto B157 end else begin D.Step(153); goto B153 end;
  B153:
    PC := 154;
    D.Enter(5,D.Frame^);
    Exit;
  B154:
    D.ResultWord(141);
    D.ReturnFrame();
    Exit;
  B157:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(145); goto B145 end else begin D.Step(165); goto B165 end;
  B165:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 171;
    D.Invoke(D.Target(1),4);
    Exit;
  B171:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(180); goto B180 end else begin D.Step(176); goto B176 end;
  B176:
    PC := 177;
    D.Enter(5,D.Frame^);
    Exit;
  B177:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B180:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := LongInt(Int64(v4) + (4));
    v6 := SarLongInt(v5,2 and 31);
    D.ForwardWords(v2,v3,v6);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := LongInt(Int64(v10) + (10));
    D.Words[D.Check(Int64(v9)+0)] := v11;
    v12 := D.Global(3);
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 207;
    D.Invoke(D.Target(1),18);
    Exit;
  B207:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 211;
    D.Invoke(D.Target(3),12);
    Exit;
  B211:
    PC := 214;
    D.Invoke(D.Target(3),7);
    Exit;
  B214:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B216, B233, B239, B241, B244, B247, B258, B260, B268, B274, B276, B284, B288, B291;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      216: goto B216;
      233: goto B233;
      239: goto B239;
      241: goto B241;
      244: goto B244;
      247: goto B247;
      258: goto B258;
      260: goto B260;
      268: goto B268;
      274: goto B274;
      276: goto B276;
      284: goto B284;
      288: goto B288;
      291: goto B291;
    else D.Trap('invalid continuation') end;
  B216:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.CopyWords(v7,v4,v6);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+0)] := 2147483520;
    PC := 233;
    D.Invoke(D.Target(3),6);
    Exit;
  B233:
    v1 := -(1);
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 239;
    D.Invoke(D.Target(3),16);
    Exit;
  B239:
    v1 := D.Argument();
    if v1=0 then begin D.Step(247); goto B247 end else begin D.Step(241); goto B241 end;
  B241:
    PC := 244;
    D.Invoke(D.Target(3),7);
    Exit;
  B244:
    D.ResultWord(134);
    D.ReturnFrame();
    Exit;
  B247:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(284); goto B284 end else begin D.Step(258); goto B258 end;
  B258:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(260); goto B260 end;
  B260:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(276); goto B276 end else begin D.Step(268); goto B268 end;
  B268:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (10));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    PC := 274;
    D.Enter(5,D.Frame^);
    Exit;
  B274:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B276:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(260); goto B260 end else begin D.Step(284); goto B284 end;
  B284:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 288;
    D.Invoke(D.Target(3),12);
    Exit;
  B288:
    PC := 291;
    D.Invoke(D.Target(3),7);
    Exit;
  B291:
    D.ResultWord(143);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B294, B304;
  var v1: LongInt;
  begin
    case PC of
      294: goto B294;
      304: goto B304;
    else D.Trap('invalid continuation') end;
  B294:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(1);
    PC := 304;
    D.Invoke(D.Target(3),11);
    Exit;
  B304:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    24..24: Routine4;
    32..39: Routine5;
    40..93: Routine2;
    96..214: Routine1;
    216..291: Routine3;
    294..304: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
