unit ExAot203_coolIO;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from lib286p/coolIO.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init203(var Image: TCodeModule);
procedure Run203(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init203(var Image: TCodeModule);
  const DataBytes: array[0..255] of Byte = (
    99,111,111,108,73,79,0,0,34,37,115,34,58,32,37,37,115,0,0,0,37,115,0,0,0,0,0,0,114,0,0,0,
    114,0,0,0,0,0,0,0,37,115,46,100,0,0,0,0,37,115,46,109,0,0,0,0,37,115,46,115,121,109,0,0,
    37,115,46,115,121,109,0,0,104,119,0,0,37,115,46,114,101,102,0,0,104,119,0,0,37,115,46,99,111,100,0,0,
    104,119,0,0,37,115,46,99,111,100,0,0,119,0,0,0,176,2,0,0,210,2,0,0,210,2,0,0,244,2,0,0,
    250,2,0,0,28,3,0,0,66,3,0,0,104,3,0,0,142,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    87,65,82,78,73,78,71,58,32,34,37,115,34,32,37,37,115,0,0,0,37,115,0,0,114,119,0,0,0,0,0,0,
    219,5,0,0,124,2,0,0,185,3,0,0,55,5,0,0,93,4,0,0,64,0,0,0,131,0,0,0,185,0,0,0,
    42,1,0,0,157,1,0,0,162,1,0,0,4,2,0,0,42,2,0,0,138,4,0,0,192,4,0,0,11,5,0,0);

  begin with Image do begin
    Name := 'coolIO'; Path := Name+'.pas';
    Pool := 48; Procs := 16; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 13; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 64;
    Imports[2].Target := 202;
    Imports[3].Target := 36;
    Imports[4].Target := 34;
    Imports[5].Target := 32;
    Imports[6].Target := 52;
  end end;

procedure Run203(var PC: Integer; const D: TDirectContext);
  procedure Routine5;
  label B64, B83, B111, B114, B115, B119, B128, B130;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      64: goto B64;
      83: goto B83;
      111: goto B111;
      114: goto B114;
      115: goto B115;
      119: goto B119;
      128: goto B128;
      130: goto B130;
    else D.Trap('invalid continuation') end;
  B64:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.ExternalWord(D.Target(4),8);
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(130); goto B130 end else begin D.Step(83); goto B83 end;
  B83:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.ExternalWord(D.Target(4),9);
    v5 := D.Pool()+2;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(9);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 111;
    D.Invoke(D.Target(5),6);
    Exit;
  B111:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    begin D.Step(114); goto B114 end;
  B114:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    begin D.Step(115); goto B115 end;
  B115:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Pool()+5;
    D.ResultWord(v2);
    begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Reserve(0);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 128;
    D.IndirectCall();
    Exit;
  B128:
    D.Release(1);
    begin D.Step(130); goto B130 end;
  B130:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B131, B142, B144, B151, B155, B172;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      131: goto B131;
      142: goto B142;
      144: goto B144;
      151: goto B151;
      155: goto B155;
      172: goto B172;
    else D.Trap('invalid continuation') end;
  B131:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(144); goto B144 end else begin D.Step(142); goto B142 end;
  B142:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B144:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 4096);
    if v2=0 then begin D.Step(155); goto B155 end else begin D.Step(151); goto B151 end;
  B151:
    D.Words[D.Check(D.Frame^+5)] := 4096;
    begin D.Step(155); goto B155 end;
  B155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v3)+2)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 172;
    D.Invoke(D.Target(4),34);
    Exit;
  B172:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (5));
    v5 := D.Words[D.Check(D.Frame^+5)];
    Dec(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+3)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B185, B195, B202, B204, B206, B220, B226, B243, B249, B255, B269, B282, B284;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      185: goto B185;
      195: goto B195;
      202: goto B202;
      204: goto B204;
      206: goto B206;
      220: goto B220;
      226: goto B226;
      243: goto B243;
      249: goto B249;
      255: goto B255;
      269: goto B269;
      282: goto B282;
      284: goto B284;
    else D.Trap('invalid continuation') end;
  B185:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(226); goto B226 end else begin D.Step(202); goto B202 end;
  B202:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 204;
    D.Enter(6,D.Frame^);
    Exit;
  B204:
    v1 := D.Argument();
    if v1=0 then begin D.Step(220); goto B220 end else begin D.Step(206); goto B206 end;
  B206:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 > 0);
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v5,v6)] := Byte(0);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+6)] := v8;
    D.ReturnFrame();
    Exit;
  B220:
    v1 := D.Pool()+6;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 226;
    D.Enter(5,D.Frame^);
    Exit;
  B226:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (3));
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := Ord(v8 = 30);
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(284); goto B284 end else begin D.Step(243); goto B243 end;
  B243:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 10);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(284); goto B284 end else begin D.Step(249); goto B249 end;
  B249:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 32);
    if v2=0 then begin D.Step(195); goto B195 end else begin D.Step(255); goto B255 end;
  B255:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v4);
    v5 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := Ord(v6 >= v8);
    if v9=0 then begin D.Step(195); goto B195 end else begin D.Step(269); goto B269 end;
  B269:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(Int64(v4)+16);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 282;
    D.Invoke(D.Target(7),3);
    Exit;
  B282:
    begin D.Step(195); goto B195 end;
  B284:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    D.Bytes[D.ByteIndex(v6,v4)] := Byte(0);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+6)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B298, B325, B331, B335, B341, B354, B364, B370, B373, B388, B412;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      298: goto B298;
      325: goto B325;
      331: goto B331;
      335: goto B335;
      341: goto B341;
      354: goto B354;
      364: goto B364;
      370: goto B370;
      373: goto B373;
      388: goto B388;
      412: goto B412;
    else D.Trap('invalid continuation') end;
  B298:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Token(0,7);
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Global(3)];
    D.Store(v6);
    v7 := D.Check(D.Frame^+7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Pool()+7;
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(1);
    PC := 325;
    D.Invoke(D.Target(4),63);
    Exit;
  B325:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 331;
    D.Enter(5,D.Frame^);
    Exit;
  B331:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(412); goto B412 end else begin D.Step(335); goto B335 end;
  B335:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 341;
    D.Invoke(D.Target(7),1);
    Exit;
  B341:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.ResultWord(v7);
    PC := 354;
    D.Invoke(D.Target(4),18);
    Exit;
  B354:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 > 4096);
    if v6=0 then begin D.Step(370); goto B370 end else begin D.Step(364); goto B364 end;
  B364:
    D.Words[D.Check(D.Frame^+9)] := 4096;
    begin D.Step(373); goto B373 end;
  B370:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(373); goto B373 end;
  B373:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 388;
    D.Invoke(D.Target(7),3);
    Exit;
  B388:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(256);
    D.ResultWord(1);
    PC := 412;
    D.Invoke(D.Target(7),3);
    Exit;
  B412:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B413, B417;
  var v1: LongInt;
  begin
    case PC of
      413: goto B413;
      417: goto B417;
    else D.Trap('invalid continuation') end;
  B413:
    v1 := D.Argument();
    D.Store(v1);
    D.Trap('TRAP 72');
    Exit;
  B417:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B418, B443, B449, B453, B468, B473, B492, B502, B507, B511, B515;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      418: goto B418;
      443: goto B443;
      449: goto B449;
      453: goto B453;
      468: goto B468;
      473: goto B473;
      492: goto B492;
      502: goto B502;
      507: goto B507;
      511: goto B511;
      515: goto B515;
    else D.Trap('invalid continuation') end;
  B418:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Token(0,9);
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Global(2)];
    D.Store(v6);
    v7 := D.Check(D.Frame^+7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Pool()+8;
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(1);
    PC := 443;
    D.Invoke(D.Target(4),63);
    Exit;
  B443:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 449;
    D.Enter(5,D.Frame^);
    Exit;
  B449:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(502); goto B502 end else begin D.Step(453); goto B453 end;
  B453:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    PC := 468;
    D.Invoke(D.Target(4),18);
    Exit;
  B468:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(1);
    PC := 473;
    D.Invoke(D.Target(7),3);
    Exit;
  B473:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v2)+5)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := SarLongInt(v5,2 and 31);
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 492;
    D.Invoke(D.Target(4),34);
    Exit;
  B492:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 502;
    D.Enter(5,D.Frame^);
    Exit;
  B502:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 507;
    D.Invoke(D.Target(4),3);
    Exit;
  B507:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(515); goto B515 end else begin D.Step(511); goto B511 end;
  B511:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 515;
    D.Enter(5,D.Frame^);
    Exit;
  B515:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B516, B526, B527, B547, B553;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      516: goto B516;
      526: goto B526;
      527: goto B527;
      547: goto B547;
      553: goto B553;
    else D.Trap('invalid continuation') end;
  B516:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(527); goto B527 end else begin D.Step(526); goto B526 end;
  B526:
    D.ReturnFrame();
    Exit;
  B527:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v3)+5)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 547;
    D.Invoke(D.Target(4),35);
    Exit;
  B547:
    v1 := D.Pool()+9;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 553;
    D.Enter(5,D.Frame^);
    Exit;
  B553:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B554, B568, B573, B581, B584, B589, B594, B605, B609, B626, B628, B632;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      554: goto B554;
      568: goto B568;
      573: goto B573;
      581: goto B581;
      584: goto B584;
      589: goto B589;
      594: goto B594;
      605: goto B605;
      609: goto B609;
      626: goto B626;
      628: goto B628;
      632: goto B632;
    else D.Trap('invalid continuation') end;
  B554:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Token(0,11);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(568); goto B568 end;
  B568:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(589); goto B589 end else begin D.Step(573); goto B573 end;
  B573:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 581;
    D.Invoke(D.Target(6),3);
    Exit;
  B581:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(589); goto B589 end else begin D.Step(584); goto B584 end;
  B584:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(568); goto B568 end;
  B589:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(609); goto B609 end else begin D.Step(594); goto B594 end;
  B594:
    v1 := D.Check(D.Frame^+9);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 605;
    D.Invoke(D.Target(4),2);
    Exit;
  B605:
    D.Release(1);
    begin D.Step(628); goto B628 end;
  B609:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+9);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 626;
    D.Invoke(D.Target(4),47);
    Exit;
  B626:
    D.Release(2);
    begin D.Step(628); goto B628 end;
  B628:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 632;
    D.Enter(5,D.Frame^);
    Exit;
  B632:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B636, B652, B685, B688, B713, B721, B722, B747, B755, B756, B761, B762, B787, B795, B796, B821, B833, B834, B859, B871, B872, B897, B909, B910, B935, B947, B948, B952;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      636: goto B636;
      652: goto B652;
      685: goto B685;
      688: goto B688;
      713: goto B713;
      721: goto B721;
      722: goto B722;
      747: goto B747;
      755: goto B755;
      756: goto B756;
      761: goto B761;
      762: goto B762;
      787: goto B787;
      795: goto B795;
      796: goto B796;
      821: goto B821;
      833: goto B833;
      834: goto B834;
      859: goto B859;
      871: goto B871;
      872: goto B872;
      897: goto B897;
      909: goto B909;
      910: goto B910;
      935: goto B935;
      947: goto B947;
      948: goto B948;
      952: goto B952;
    else D.Trap('invalid continuation') end;
  B636:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Pool()+28;
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 652;
    D.Invoke(D.Target(7),1);
    Exit;
  B652:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v7)+7)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+3)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := Ord((v14>=0) and (v14<=8));
    D.ResultWord(v14);
    if v15=0 then begin D.Step(948); goto B948 end else begin D.Step(685); goto B685 end;
  B685:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B688:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+10;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 713;
    D.Invoke(D.Target(3),4);
    Exit;
  B713:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v3);
    PC := 721;
    D.Enter(8,D.Frame^);
    Exit;
  B721:
    D.ReturnFrame();
    Exit;
  B722:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+12;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 747;
    D.Invoke(D.Target(3),4);
    Exit;
  B747:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v3);
    PC := 755;
    D.Enter(8,D.Frame^);
    Exit;
  B755:
    D.ReturnFrame();
    Exit;
  B756:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 761;
    D.Enter(8,D.Frame^);
    Exit;
  B761:
    D.ReturnFrame();
    Exit;
  B762:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+14;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 787;
    D.Invoke(D.Target(3),4);
    Exit;
  B787:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v3);
    PC := 795;
    D.Enter(10,D.Frame^);
    Exit;
  B795:
    D.ReturnFrame();
    Exit;
  B796:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+16;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 821;
    D.Invoke(D.Target(3),4);
    Exit;
  B821:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+18;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(v4);
    PC := 833;
    D.Enter(12,D.Frame^);
    Exit;
  B833:
    D.ReturnFrame();
    Exit;
  B834:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+19;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 859;
    D.Invoke(D.Target(3),4);
    Exit;
  B859:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+21;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(v4);
    PC := 871;
    D.Enter(12,D.Frame^);
    Exit;
  B871:
    D.ReturnFrame();
    Exit;
  B872:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+22;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 897;
    D.Invoke(D.Target(3),4);
    Exit;
  B897:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+24;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(v4);
    PC := 909;
    D.Enter(12,D.Frame^);
    Exit;
  B909:
    D.ReturnFrame();
    Exit;
  B910:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+25;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 935;
    D.Invoke(D.Target(3),4);
    Exit;
  B935:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+27;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v4);
    PC := 947;
    D.Enter(12,D.Frame^);
    Exit;
  B947:
    D.ReturnFrame();
    Exit;
  B948:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B952:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B953, B967, B976, B980, B987, B998, B1004, B1016, B1018, B1027, B1034, B1043, B1052, B1059, B1066, B1071, B1076, B1078, B1083, B1090, B1092, B1099, B1111, B1116;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      953: goto B953;
      967: goto B967;
      976: goto B976;
      980: goto B980;
      987: goto B987;
      998: goto B998;
      1004: goto B1004;
      1016: goto B1016;
      1018: goto B1018;
      1027: goto B1027;
      1034: goto B1034;
      1043: goto B1043;
      1052: goto B1052;
      1059: goto B1059;
      1066: goto B1066;
      1071: goto B1071;
      1076: goto B1076;
      1078: goto B1078;
      1083: goto B1083;
      1090: goto B1090;
      1092: goto B1092;
      1099: goto B1099;
      1111: goto B1111;
      1116: goto B1116;
    else D.Trap('invalid continuation') end;
  B953:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(7) shr (v4 and 31)));
    if v5=0 then begin D.Step(1018); goto B1018 end else begin D.Step(967); goto B967 end;
  B967:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1111); goto B1111 end else begin D.Step(976); goto B976 end;
  B976:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 980;
    D.Invoke(D.Target(4),3);
    Exit;
  B980:
    v1 := D.Pool()+37;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 987;
    D.Enter(5,D.Frame^);
    Exit;
  B987:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 998;
    D.Invoke(D.Target(7),3);
    Exit;
  B998:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 1004;
    D.Invoke(D.Target(7),2);
    Exit;
  B1004:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1016;
    D.Invoke(D.Target(7),3);
    Exit;
  B1016:
    begin D.Step(1111); goto B1111 end;
  B1018:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(480) shr (v3 and 31)));
    if v4=0 then begin D.Step(1092); goto B1092 end else begin D.Step(1027); goto B1027 end;
  B1027:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1111); goto B1111 end else begin D.Step(1034); goto B1034 end;
  B1034:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    if v6=0 then begin D.Step(1066); goto B1066 end else begin D.Step(1043); goto B1043 end;
  B1043:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(384) shr (v3 and 31)));
    if v4=0 then begin D.Step(1066); goto B1066 end else begin D.Step(1052); goto B1052 end;
  B1052:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(4),6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1059;
    D.Invoke(D.Target(4),44);
    Exit;
  B1059:
    v1 := D.Pool()+38;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1066;
    D.Enter(5,D.Frame^);
    Exit;
  B1066:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    if v3=0 then begin D.Step(1078); goto B1078 end else begin D.Step(1071); goto B1071 end;
  B1071:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1076;
    D.Invoke(D.Target(4),3);
    Exit;
  B1076:
    begin D.Step(1083); goto B1083 end;
  B1078:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1083;
    D.Invoke(D.Target(4),4);
    Exit;
  B1083:
    v1 := D.Pool()+39;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1090;
    D.Enter(5,D.Frame^);
    Exit;
  B1090:
    begin D.Step(1111); goto B1111 end;
  B1092:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(1111); goto B1111 end else begin D.Step(1099); goto B1099 end;
  B1099:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1111;
    D.Invoke(D.Target(7),3);
    Exit;
  B1111:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 1116;
    D.Invoke(D.Target(7),2);
    Exit;
  B1116:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1117, B1128, B1133, B1138, B1147, B1153, B1159, B1161;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1117: goto B1117;
      1128: goto B1128;
      1133: goto B1133;
      1138: goto B1138;
      1147: goto B1147;
      1153: goto B1153;
      1159: goto B1159;
      1161: goto B1161;
    else D.Trap('invalid continuation') end;
  B1117:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(2)];
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1133); goto B1133 end else begin D.Step(1128); goto B1128 end;
  B1128:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 1133;
    D.Invoke(D.Target(4),61);
    Exit;
  B1133:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1161); goto B1161 end else begin D.Step(1138); goto B1138 end;
  B1138:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Global(4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 1147;
    D.Invoke(D.Target(6),7);
    Exit;
  B1147:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1153;
    D.Invoke(D.Target(4),3);
    Exit;
  B1153:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1159;
    D.Invoke(D.Target(7),2);
    Exit;
  B1159:
    begin D.Step(1133); goto B1133 end;
  B1161:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1162, B1198, B1213;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1162: goto B1162;
      1198: goto B1198;
      1213: goto B1213;
    else D.Trap('invalid continuation') end;
  B1162:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Reserve(2);
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 127;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Pool()+40;
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(17);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    D.RestoreValues(v10);
    D.ResultWord(0);
    PC := 1198;
    D.Invoke(D.Target(5),6);
    Exit;
  B1198:
    D.Release(3);
    v1 := D.Pool()+45;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1213;
    D.IndirectCall();
    Exit;
  B1213:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1216, B1232, B1238, B1246, B1247, B1258, B1264, B1272, B1273, B1279;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1216: goto B1216;
      1232: goto B1232;
      1238: goto B1238;
      1246: goto B1246;
      1247: goto B1247;
      1258: goto B1258;
      1264: goto B1264;
      1272: goto B1272;
      1273: goto B1273;
      1279: goto B1279;
    else D.Trap('invalid continuation') end;
  B1216:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1232;
    D.Invoke(D.Target(6),1);
    Exit;
  B1232:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1247); goto B1247 end else begin D.Step(1238); goto B1238 end;
  B1238:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1246;
    D.Enter(13,v4);
    Exit;
  B1246:
    D.ReturnFrame();
    Exit;
  B1247:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+46;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 1258;
    D.Invoke(D.Target(4),1);
    Exit;
  B1258:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1273); goto B1273 end else begin D.Step(1264); goto B1264 end;
  B1264:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1272;
    D.Enter(13,v4);
    Exit;
  B1272:
    D.ReturnFrame();
    Exit;
  B1273:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1279;
    D.Invoke(D.Target(7),1);
    Exit;
  B1279:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Global(4)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1291, B1301, B1307, B1309, B1311, B1317, B1323, B1331, B1333;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1291: goto B1291;
      1301: goto B1301;
      1307: goto B1307;
      1309: goto B1309;
      1311: goto B1311;
      1317: goto B1317;
      1323: goto B1323;
      1331: goto B1331;
      1333: goto B1333;
    else D.Trap('invalid continuation') end;
  B1291:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1307); goto B1307 end end else begin D.Step(1301); goto B1301 end;
  B1301:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(1307); goto B1307 end;
  B1307:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1311); goto B1311 end else begin D.Step(1309); goto B1309 end;
  B1309:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1311:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1317;
    D.Invoke(D.Target(4),60);
    Exit;
  B1317:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1333); goto B1333 end else begin D.Step(1323); goto B1323 end;
  B1323:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1331;
    D.Enter(13,v4);
    Exit;
  B1331:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1333:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1335, B1347, B1352, B1355, B1359, B1366, B1369, B1373, B1375, B1384, B1395, B1400, B1408, B1410, B1411, B1428, B1443, B1460, B1470, B1471, B1478, B1483, B1491, B1493, B1494;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1335: goto B1335;
      1347: goto B1347;
      1352: goto B1352;
      1355: goto B1355;
      1359: goto B1359;
      1366: goto B1366;
      1369: goto B1369;
      1373: goto B1373;
      1375: goto B1375;
      1384: goto B1384;
      1395: goto B1395;
      1400: goto B1400;
      1408: goto B1408;
      1410: goto B1410;
      1411: goto B1411;
      1428: goto B1428;
      1443: goto B1443;
      1460: goto B1460;
      1470: goto B1470;
      1471: goto B1471;
      1478: goto B1478;
      1483: goto B1483;
      1491: goto B1491;
      1493: goto B1493;
      1494: goto B1494;
    else D.Trap('invalid continuation') end;
  B1335:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+12)] := v2;
    PC := 1347;
    D.Enter(4,D.Frame^);
    Exit;
  B1347:
    v1 := D.Global(2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1352;
    D.Enter(15,D.Frame^);
    Exit;
  B1352:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1359); goto B1359 end else begin D.Step(1355); goto B1355 end;
  B1355:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Global(2)] := v1;
    begin D.Step(1359); goto B1359 end;
  B1359:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1366;
    D.Enter(15,D.Frame^);
    Exit;
  B1366:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1373); goto B1373 end else begin D.Step(1369); goto B1369 end;
  B1369:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Global(3)] := v1;
    begin D.Step(1373); goto B1373 end;
  B1373:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1375); goto B1375 end;
  B1375:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 1384;
    D.Invoke(D.Target(3),12);
    Exit;
  B1384:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(61);
    PC := 1395;
    D.Invoke(D.Target(3),13);
    Exit;
  B1395:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1408); goto B1408 end end else begin D.Step(1400); goto B1400 end;
  B1400:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 61);
    D.ResultWord(v5);
    begin D.Step(1408); goto B1408 end;
  B1408:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1411); goto B1411 end else begin D.Step(1410); goto B1410 end;
  B1410:
    D.ReturnFrame();
    Exit;
  B1411:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v6) - (v7));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 1428;
    D.Invoke(D.Target(3),9);
    Exit;
  B1428:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(32);
    PC := 1443;
    D.Invoke(D.Target(3),13);
    Exit;
  B1443:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v6) - (v7));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 1460;
    D.Invoke(D.Target(3),9);
    Exit;
  B1460:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Pool()+47;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1471); goto B1471 end else begin D.Step(1470); goto B1470 end;
  B1470:
    D.ReturnFrame();
    Exit;
  B1471:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 1478;
    D.Enter(14,D.Frame^);
    Exit;
  B1478:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1491); goto B1491 end end else begin D.Step(1483); goto B1483 end;
  B1483:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 32);
    D.ResultWord(v5);
    begin D.Step(1491); goto B1491 end;
  B1491:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1494); goto B1494 end else begin D.Step(1493); goto B1493 end;
  B1493:
    D.ReturnFrame();
    Exit;
  B1494:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1375); goto B1375 end;
  end;
  procedure Routine0;
  label B1499;
  var v1, v2: LongInt;
  begin
    case PC of
      1499: goto B1499;
    else D.Trap('invalid continuation') end;
  B1499:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Global(2)] := v1;
    v2 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Global(3)] := v2;
    D.Words[D.Global(4)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    64..130: Routine5;
    131..172: Routine6;
    185..284: Routine7;
    298..412: Routine8;
    413..417: Routine9;
    418..515: Routine10;
    516..553: Routine11;
    554..632: Routine12;
    636..952: Routine1;
    953..1116: Routine2;
    1117..1161: Routine4;
    1162..1213: Routine13;
    1216..1279: Routine14;
    1291..1333: Routine15;
    1335..1494: Routine3;
    1499..1499: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
