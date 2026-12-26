unit ExAot821_abcsem;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from abc_new/abcsem.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init821(var Image: TCodeModule);
procedure Run821(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init821(var Image: TCodeModule);
  const DataBytes: array[0..71] of Byte = (
    97,98,99,115,101,109,0,0,37,115,32,61,32,37,115,92,110,0,0,0,37,115,58,32,63,92,110,0,118,118,118,0,
    77,105,115,115,105,110,103,32,118,118,118,46,97,98,99,0,146,0,0,0,16,0,0,0,48,0,0,0,95,0,0,0,
    4,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'abcsem'; Path := Name+'.pas';
    Pool := 12; Procs := 4; Code := Procs;
    Multi := 1; Extra := 64;
    Globals := 11; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 45;
    Imports[1].Target := 36;
    Imports[2].Target := 41;
    Imports[3].Target := 201;
  end end;

procedure Run821(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B16, B44;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      16: goto B16;
      44: goto B44;
    else D.Trap('invalid continuation') end;
  B16:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 63+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := 63+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+4)] := v8;
    D.CopyWords(v8,v6,v7);
    v9 := D.Pool()+2;
    v10 := D.Reserve(0);
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v11);
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v12);
    D.ResultWord(v9);
    D.ResultWord(9);
    D.ResultWord(v10);
    D.ResultWord(1);
    PC := 44;
    D.Invoke(D.Target(2),12);
    Exit;
  B44:
    D.Release(2);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B48, B54, B59, B66, B76, B84, B86, B88, B93;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      48: goto B48;
      54: goto B54;
      59: goto B59;
      66: goto B66;
      76: goto B76;
      84: goto B84;
      86: goto B86;
      88: goto B88;
      93: goto B93;
    else D.Trap('invalid continuation') end;
  B48:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(54); goto B54 end;
  B54:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(93); goto B93 end else begin D.Step(59); goto B59 end;
  B59:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(93); goto B93 end else begin D.Step(66); goto B66 end;
  B66:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 42);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(84); goto B84 end end else begin D.Step(76); goto B76 end;
  B76:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 37);
    D.ResultWord(v5);
    begin D.Step(84); goto B84 end;
  B84:
    v1 := D.Argument();
    if v1=0 then begin D.Step(88); goto B88 end else begin D.Step(86); goto B86 end;
  B86:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B88:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(54); goto B54 end;
  B93:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B95, B106, B108, B116, B117, B123, B126, B138, B141, B144;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      95: goto B95;
      106: goto B106;
      108: goto B108;
      116: goto B116;
      117: goto B117;
      123: goto B123;
      126: goto B126;
      138: goto B138;
      141: goto B141;
      144: goto B144;
    else D.Trap('invalid continuation') end;
  B95:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 106;
    D.Enter(2,D.Frame^);
    Exit;
  B106:
    v1 := D.Argument();
    if v1=0 then begin D.Step(117); goto B117 end else begin D.Step(108); goto B108 end;
  B108:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Token(0,1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 116;
    D.Invoke(D.Target(1),4);
    Exit;
  B116:
    D.ReturnFrame();
    Exit;
  B117:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 123;
    D.Invoke(D.Target(1),5);
    Exit;
  B123:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(141); goto B141 end else begin D.Step(126); goto B126 end;
  B126:
    v1 := D.Pool()+5;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 138;
    D.Invoke(D.Target(2),12);
    Exit;
  B138:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B141:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 144;
    D.Enter(1,D.Frame^);
    Exit;
  B144:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B146, B157, B160, B170, B174, B185, B211, B220, B225;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      146: goto B146;
      157: goto B157;
      160: goto B160;
      170: goto B170;
      174: goto B174;
      185: goto B185;
      211: goto B211;
      220: goto B220;
      225: goto B225;
    else D.Trap('invalid continuation') end;
  B146:
    D.Words[D.Global(2)] := 2147483520;
    v1 := D.Global(2);
    v2 := D.Pool()+7;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 157;
    D.Invoke(D.Target(1),1);
    Exit;
  B157:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(174); goto B174 end else begin D.Step(160); goto B160 end;
  B160:
    v1 := D.Pool()+8;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 170;
    D.Invoke(D.Target(2),12);
    Exit;
  B170:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B174:
    D.Words[D.Global(3)] := 0;
    v1 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Global(5)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(220); goto B220 end else begin D.Step(185); goto B185 end;
  B185:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := D.Words[D.Global(3)];
    v4 := D.ExternalWord(D.Target(4),3);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v3));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v6)+1)];
    if (v8<0) or (v8>255) then D.Trap('range');
    v9 := LongInt(Int64(v8) + (4));
    v10 := SarLongInt(v9,2 and 31);
    D.ForwardWords(v1,v7,v10);
    v11 := D.Words[D.Global(4)];
    D.ResultWord(v11);
    PC := 211;
    D.Enter(3,D.Frame^);
    Exit;
  B211:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(185); goto B185 end else begin D.Step(220); goto B220 end;
  B220:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 225;
    D.Invoke(D.Target(1),3);
    Exit;
  B225:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    16..44: Routine1;
    48..93: Routine2;
    95..144: Routine3;
    146..225: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
