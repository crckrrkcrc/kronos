unit ExAot367_re;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ns/re.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init367(var Image: TCodeModule);
procedure Run367(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init367(var Image: TCodeModule);
  const DataBytes: array[0..163] of Byte = (
    114,101,0,0,73,79,32,101,114,114,111,114,46,92,110,0,114,101,32,123,60,102,105,108,101,32,110,97,109,101,62,125,
    92,110,0,0,114,0,0,0,32,37,0,0,32,37,36,50,104,0,0,0,32,0,0,0,37,99,0,0,46,0,0,0,
    92,110,0,0,103,108,111,98,97,108,115,58,32,37,52,100,32,98,121,116,101,115,92,110,0,0,0,0,99,111,100,101,
    32,32,32,58,32,37,52,100,32,98,121,116,101,115,92,110,0,0,0,0,37,36,54,104,58,32,37,36,56,104,92,110,
    0,0,0,0,92,110,0,0,57,0,0,0,12,0,0,0,33,0,0,0,6,0,0,0,64,0,0,0,2,0,0,0,
    16,0,0,0);

  begin with Image do begin
    Name := 're'; Path := Name+'.pas';
    Pool := 34; Procs := 3; Code := Procs;
    Multi := 2; Extra := 80;
    Globals := 17; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 368;
    Imports[2].Target := 7;
    Imports[3].Target := 36;
    Imports[4].Target := 41;
    Imports[5].Target := 45;
  end end;

procedure Run367(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B12, B18, B28, B32;
  var v1, v2: LongInt;
  begin
    case PC of
      12: goto B12;
      18: goto B18;
      28: goto B28;
      32: goto B32;
    else D.Trap('invalid continuation') end;
  B12:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(32); goto B32 end else begin D.Step(18); goto B18 end;
  B18:
    v1 := D.Pool()+1;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 28;
    D.Invoke(D.Target(4),5);
    Exit;
  B28:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B32:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B33, B44, B45;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      33: goto B33;
      44: goto B44;
      45: goto B45;
    else D.Trap('invalid continuation') end;
  B33:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 44;
    D.Invoke(D.Target(3),30);
    Exit;
  B44:
    PC := 45;
    D.Enter(1,D.Frame^);
    Exit;
  B45:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Global(7);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B57, B71, B82, B85, B87, B111, B112, B119, B121, B132, B137, B147, B158, B175, B186, B196, B207, B218, B229, B246, B250, B260, B269, B279, B281, B288, B289, B303, B319, B339, B346, B347, B356, B376, B387, B394, B402, B407, B417, B419, B424, B435;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      57: goto B57;
      71: goto B71;
      82: goto B82;
      85: goto B85;
      87: goto B87;
      111: goto B111;
      112: goto B112;
      119: goto B119;
      121: goto B121;
      132: goto B132;
      137: goto B137;
      147: goto B147;
      158: goto B158;
      175: goto B175;
      186: goto B186;
      196: goto B196;
      207: goto B207;
      218: goto B218;
      229: goto B229;
      246: goto B246;
      250: goto B250;
      260: goto B260;
      269: goto B269;
      279: goto B279;
      281: goto B281;
      288: goto B288;
      289: goto B289;
      303: goto B303;
      319: goto B319;
      339: goto B339;
      346: goto B346;
      347: goto B347;
      356: goto B356;
      376: goto B376;
      387: goto B387;
      394: goto B394;
      402: goto B402;
      407: goto B407;
      417: goto B417;
      419: goto B419;
      424: goto B424;
      435: goto B435;
    else D.Trap('invalid continuation') end;
  B57:
    D.Words[D.Global(3)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(5)] := 2147483520;
    v2 := D.ExternalWord(D.Target(1),3);
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(85); goto B85 end else begin D.Step(71); goto B71 end;
  B71:
    v1 := D.Pool()+4;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 82;
    D.Invoke(D.Target(4),5);
    Exit;
  B82:
    D.Finished^ := True;
    Exit;
  B85:
    D.Words[D.Global(8)] := 0;
    begin D.Step(87); goto B87 end;
  B87:
    v1 := D.Global(5);
    v2 := D.ExternalWord(D.Target(1),2);
    v3 := D.Words[D.Global(8)];
    v4 := D.ExternalWord(D.Target(1),3);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v3));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v6)+1)];
    v9 := D.Pool()+9;
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(1);
    PC := 111;
    D.Invoke(D.Target(3),1);
    Exit;
  B111:
    PC := 112;
    D.Enter(1,D.Frame^);
    Exit;
  B112:
    D.ResultWord(45);
    D.ResultWord(114);
    PC := 119;
    D.Invoke(D.Target(1),3);
    Exit;
  B119:
    v1 := D.Argument();
    if v1=0 then begin D.Step(281); goto B281 end else begin D.Step(121); goto B121 end;
  B121:
    v1 := D.Token(0,2);
    D.ResultWord(16252928);
    D.ResultWord(v1);
    PC := 132;
    D.Invoke(D.Target(5),2);
    Exit;
  B132:
    D.Words[D.Global(7)] := 0;
    PC := 137;
    D.Invoke(D.Target(5),1);
    Exit;
  B137:
    v1 := D.Pool()+10;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 147;
    D.Invoke(D.Target(2),12);
    Exit;
  B147:
    D.Words[D.Global(8)] := 0;
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(186); goto B186 end else begin D.Step(158); goto B158 end;
  B158:
    v1 := D.Pool()+11;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(8)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 175;
    D.Invoke(D.Target(2),12);
    Exit;
  B175:
    D.Release(1);
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(8)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(158); goto B158 end else begin D.Step(186); goto B186 end;
  B186:
    v1 := D.Pool()+13;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 196;
    D.Invoke(D.Target(2),12);
    Exit;
  B196:
    D.Words[D.Global(8)] := 0;
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(269); goto B269 end else begin D.Step(207); goto B207 end;
  B207:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 >= 32);
    if v4=0 then begin D.Step(250); goto B250 end else begin D.Step(218); goto B218 end;
  B218:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 122);
    if v4=0 then begin D.Step(250); goto B250 end else begin D.Step(229); goto B229 end;
  B229:
    v1 := D.Pool()+14;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(8)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 246;
    D.Invoke(D.Target(2),12);
    Exit;
  B246:
    D.Release(1);
    begin D.Step(260); goto B260 end;
  B250:
    v1 := D.Pool()+15;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 260;
    D.Invoke(D.Target(2),12);
    Exit;
  B260:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(8)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(207); goto B207 end else begin D.Step(269); goto B269 end;
  B269:
    v1 := D.Pool()+16;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 279;
    D.Invoke(D.Target(2),12);
    Exit;
  B279:
    begin D.Step(132); goto B132 end;
  B281:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 288;
    D.Invoke(D.Target(3),30);
    Exit;
  B288:
    PC := 289;
    D.Enter(1,D.Frame^);
    Exit;
  B289:
    v1 := D.Pool()+17;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 303;
    D.Invoke(D.Target(2),12);
    Exit;
  B303:
    D.Release(1);
    v1 := D.Pool()+23;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 319;
    D.Invoke(D.Target(2),12);
    Exit;
  B319:
    D.Release(1);
    v1 := D.Global(3);
    v2 := D.Global(4);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v5) + (3));
    v7 := SarLongInt(v6,2 and 31);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 339;
    D.Invoke(D.Target(6),3);
    Exit;
  B339:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 346;
    D.Invoke(D.Target(3),30);
    Exit;
  B346:
    PC := 347;
    D.Enter(1,D.Frame^);
    Exit;
  B347:
    D.Words[D.Global(8)] := 0;
    v1 := D.Words[D.Global(4)];
    D.Words[D.Global(9)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(387); goto B387 end else begin D.Step(356); goto B356 end;
  B356:
    v1 := D.Pool()+29;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(8)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.Store(v4);
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Global(4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 376;
    D.Invoke(D.Target(2),12);
    Exit;
  B376:
    D.Release(2);
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(8)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(356); goto B356 end else begin D.Step(387); goto B387 end;
  B387:
    v1 := D.Token(0,2);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 394;
    D.Invoke(D.Target(5),2);
    Exit;
  B394:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(419); goto B419 end else begin D.Step(402); goto B402 end;
  B402:
    D.Words[D.Global(7)] := 0;
    PC := 407;
    D.Invoke(D.Target(5),1);
    Exit;
  B407:
    v1 := D.Pool()+33;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 417;
    D.Invoke(D.Target(2),12);
    Exit;
  B417:
    begin D.Step(394); goto B394 end;
  B419:
    v1 := D.Global(5);
    D.ResultWord(v1);
    PC := 424;
    D.Invoke(D.Target(3),3);
    Exit;
  B424:
    v1 := D.Global(8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(8)];
    v3 := D.ExternalWord(D.Target(1),3);
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(87); goto B87 end else begin D.Step(435); goto B435 end;
  B435:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    12..32: Routine1;
    33..45: Routine2;
    57..435: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
