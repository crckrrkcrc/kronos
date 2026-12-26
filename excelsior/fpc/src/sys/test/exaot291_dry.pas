unit ExAot291_dry;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from test/dry.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init291(var Image: TCodeModule);
procedure Run291(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init291(var Image: TCodeModule);
  const DataBytes: array[0..283] of Byte = (
    100,114,121,0,212,0,0,0,216,0,0,0,230,0,0,0,242,0,0,0,234,0,0,0,80,108,101,97,115,101,44,32,
    119,97,105,116,32,97,98,111,117,116,32,54,48,32,115,101,99,111,110,100,115,92,110,0,68,72,82,89,83,84,79,78,
    69,32,80,82,79,71,82,65,77,44,32,83,79,77,69,32,83,84,82,73,78,71,0,0,68,72,82,89,83,84,79,78,
    69,32,80,82,79,71,82,65,77,44,32,50,39,78,68,32,83,84,82,73,78,71,0,0,68,104,114,121,115,116,111,110,
    101,32,116,105,109,101,32,102,111,114,32,37,100,32,112,97,115,115,101,115,32,61,32,37,100,32,115,101,99,115,92,110,
    0,0,0,0,84,104,105,115,32,109,97,99,104,105,110,101,32,98,101,110,99,104,109,97,114,107,115,32,97,116,32,37,
    100,32,100,104,114,121,115,116,111,110,101,115,47,115,101,99,111,110,100,92,110,0,0,0,199,2,0,0,52,0,0,0,
    243,0,0,0,81,0,0,0,184,0,0,0,103,0,0,0,164,0,0,0,178,0,0,0,155,1,0,0,2,1,0,0,
    72,1,0,0,89,1,0,0,169,1,0,0,7,0,0,0,41,10,0,0,6,0,0,0,51,0,0,0);

  begin with Image do begin
    Name := 'dry'; Path := Name+'.pas';
    Pool := 54; Procs := 13; Code := Procs;
    Multi := 2; Extra := 2652;
    Globals := 15; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 35;
    Imports[2].Target := 43;
    Imports[3].Target := 7;
  end end;

procedure Run291(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B52, B60, B66, B76, B80;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      52: goto B52;
      60: goto B60;
      66: goto B66;
      76: goto B76;
      80: goto B80;
    else D.Trap('invalid continuation') end;
  B52:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (10));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(60); goto B60 end;
  B60:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 = 65);
    if v2=0 then begin D.Step(76); goto B76 end else begin D.Step(66); goto B66 end;
  B66:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(2)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(Int64(v2)+0)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(76); goto B76 end;
  B76:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(60); goto B60 end else begin D.Step(80); goto B80 end;
  B80:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B81, B87, B93, B96, B102;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      81: goto B81;
      87: goto B87;
      93: goto B93;
      96: goto B96;
      102: goto B102;
    else D.Trap('invalid continuation') end;
  B81:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(93); goto B93 end else begin D.Step(87); goto B87 end;
  B87:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(96); goto B96 end;
  B93:
    D.Words[D.Global(2)] := 100;
    begin D.Step(96); goto B96 end;
  B96:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 102;
    D.Enter(2,D.Frame^);
    Exit;
  B102:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B103, B110, B126, B132, B143, B157, B158;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      103: goto B103;
      110: goto B110;
      126: goto B126;
      132: goto B132;
      143: goto B143;
      157: goto B157;
      158: goto B158;
    else D.Trap('invalid continuation') end;
  B103:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(8)];
    D.ForwardWords(v3,v4,12);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Argument();
    D.Words[D.Check(Int64(v1)+3)] := 5;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(Int64(v3)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.ResultWord(v12);
    PC := 126;
    D.Enter(3,D.Frame^);
    Exit;
  B126:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(158); goto B158 end else begin D.Step(132); goto B132 end;
  B132:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+3)] := 6;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (2));
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 143;
    D.Enter(4,D.Frame^);
    Exit;
  B143:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v9) + (3));
    D.ResultWord(v7);
    D.ResultWord(10);
    D.ResultWord(v10);
    PC := 157;
    D.Enter(2,D.Frame^);
    Exit;
  B157:
    D.ReturnFrame();
    Exit;
  B158:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ForwardWords(v1,v2,12);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B164;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      164: goto B164;
    else D.Trap('invalid continuation') end;
  B164:
    D.Reserve(1);
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 = 65);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v3=0);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.Words[D.Global(5)] := 66;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B178;
  begin
    case PC of
      178: goto B178;
    else D.Trap('invalid continuation') end;
  B178:
    D.Words[D.Global(4)] := 65;
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B184, B197, B200, B203, B209, B212, B216, B222, B226, B230, B234, B238, B242;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      184: goto B184;
      197: goto B197;
      200: goto B200;
      203: goto B203;
      209: goto B209;
      212: goto B212;
      216: goto B216;
      222: goto B222;
      226: goto B226;
      230: goto B230;
      234: goto B234;
      238: goto B238;
      242: goto B242;
    else D.Trap('invalid continuation') end;
  B184:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+1;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    PC := 197;
    D.Enter(8,D.Frame^);
    Exit;
  B197:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(203); goto B203 end else begin D.Step(200); goto B200 end;
  B200:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(203); goto B203 end;
  B203:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(238); goto B238 end else begin D.Step(209); goto B209 end;
  B209:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B216:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 > 100);
    if v2=0 then begin D.Step(226); goto B226 end else begin D.Step(222); goto B222 end;
  B222:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B226:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B230:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B234:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B238:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B242:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B243;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      243: goto B243;
    else D.Trap('invalid continuation') end;
  B243:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (2));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(Int64(v6)+0)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B258, B294, B313;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      258: goto B258;
      294: goto B294;
      313: goto B313;
    else D.Trap('invalid continuation') end;
  B258:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (5));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v9)+(v10))];
    D.Words[D.Check(Int64(v6)+(v8))] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Check(Int64(v13)+30);
    v15 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+(v14))] := v15;
    v16 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(D.Frame^+10)] := v18;
    v19 := Ord(v16 <= v18);
    if v19=0 then begin D.Step(313); goto B313 end else begin D.Step(294); goto B294 end;
  B294:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v1)+Int64(v2)*51);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := LongInt(Int64(v3) + (v5));
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(294); goto B294 end else begin D.Step(313); goto B313 end;
  B313:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v2)+20);
    v4 := D.Check(Int64(v1)+Int64(v3)*51);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.Words[D.Check(Int64(v4)+(v5))] := v8;
    D.Words[D.Global(2)] := 5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B328, B341, B343;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      328: goto B328;
      341: goto B341;
      343: goto B343;
    else D.Trap('invalid continuation') end;
  B328:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(343); goto B343 end else begin D.Step(341); goto B341 end;
  B341:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B343:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B345, B351, B356, B365, B368, B376, B387, B389, B395, B397, B403, B409;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      345: goto B345;
      351: goto B351;
      356: goto B356;
      365: goto B365;
      368: goto B368;
      376: goto B376;
      387: goto B387;
      389: goto B389;
      395: goto B395;
      397: goto B397;
      403: goto B403;
      409: goto B409;
    else D.Trap('invalid continuation') end;
  B345:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(351); goto B351 end;
  B351:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 1);
    if v2=0 then begin D.Step(376); goto B376 end else begin D.Step(356); goto B356 end;
  B356:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Bytes[D.ByteIndex(v4,v6)];
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 365;
    D.Enter(10,D.Frame^);
    Exit;
  B365:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(351); goto B351 end else begin D.Step(368); goto B368 end;
  B368:
    D.Words[D.Check(D.Frame^+7)] := 65;
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(351); goto B351 end;
  B376:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 87);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v3 <= 90);
    v5 := v2 and (v4);
    if v5=0 then begin D.Step(389); goto B389 end else begin D.Step(387); goto B387 end;
  B387:
    D.Words[D.Check(D.Frame^+6)] := 7;
    begin D.Step(389); goto B389 end;
  B389:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 88);
    if v2=0 then begin D.Step(397); goto B397 end else begin D.Step(395); goto B395 end;
  B395:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B397:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(409); goto B409 end else begin D.Step(403); goto B403 end;
  B403:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],7);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B409:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B411, B421, B423;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      411: goto B411;
      421: goto B421;
      423: goto B423;
    else D.Trap('invalid continuation') end;
  B411:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(423); goto B423 end else begin D.Step(421); goto B421 end;
  B421:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B423:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B425, B439, B446, B451, B462, B468, B474, B479, B484, B509, B517, B527, B531, B538, B546, B547, B548, B563, B565, B570, B581, B586, B591, B593, B605, B609, B613, B617, B627, B647, B657, B661, B687, B708;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      425: goto B425;
      439: goto B439;
      446: goto B446;
      451: goto B451;
      462: goto B462;
      468: goto B468;
      474: goto B474;
      479: goto B479;
      484: goto B484;
      509: goto B509;
      517: goto B517;
      527: goto B527;
      531: goto B531;
      538: goto B538;
      546: goto B546;
      547: goto B547;
      548: goto B548;
      563: goto B563;
      565: goto B565;
      570: goto B570;
      581: goto B581;
      586: goto B586;
      591: goto B591;
      593: goto B593;
      605: goto B605;
      609: goto B609;
      613: goto B613;
      617: goto B617;
      627: goto B627;
      647: goto B647;
      657: goto B657;
      661: goto B661;
      687: goto B687;
      708: goto B708;
    else D.Trap('invalid continuation') end;
  B425:
    D.Reserve(14);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v3);
    D.ResultWord(50);
    PC := 439;
    D.Invoke(D.Target(3),5);
    Exit;
  B439:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(2600);
    PC := 446;
    D.Invoke(D.Target(3),5);
    Exit;
  B446:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 451;
    D.Invoke(D.Target(3),5);
    Exit;
  B451:
    v1 := D.Pool()+6;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 462;
    D.Invoke(D.Target(1),5);
    Exit;
  B462:
    v1 := D.Global(9);
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 468;
    D.Invoke(D.Target(4),1);
    Exit;
  B468:
    v1 := D.Global(8);
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 474;
    D.Invoke(D.Target(4),1);
    Exit;
  B474:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 479;
    D.Invoke(D.Target(3),3);
    Exit;
  B479:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 484;
    D.Invoke(D.Target(3),3);
    Exit;
  B484:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v4)+2)] := 2;
    v5 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v5)+3)] := 40;
    v6 := D.Words[D.Global(8)];
    v7 := LongInt(Int64(v6) + (4));
    v8 := D.Pool()+14;
    D.ForwardWords(v7,v8,8);
    D.ResultWord(2);
    PC := 509;
    D.Invoke(D.Target(2),5);
    Exit;
  B509:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 49999;
    begin D.Step(517); goto B517 end;
  B517:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(517); goto B517 end else begin D.Step(527); goto B527 end;
  B527:
    D.ResultWord(2);
    PC := 531;
    D.Invoke(D.Target(2),5);
    Exit;
  B531:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    D.Words[D.Check(D.Frame^+14)] := v3;
    D.ResultWord(2);
    PC := 538;
    D.Invoke(D.Target(2),5);
    Exit;
  B538:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 49999;
    begin D.Step(546); goto B546 end;
  B546:
    PC := 547;
    D.Enter(7,D.Frame^);
    Exit;
  B547:
    PC := 548;
    D.Enter(6,D.Frame^);
    Exit;
  B548:
    D.Words[D.Check(D.Frame^+4)] := 2;
    D.Words[D.Check(D.Frame^+5)] := 3;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+22;
    D.ForwardWords(v1,v2,8);
    D.Words[D.Check(D.Frame^+9)] := 1;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 563;
    D.Enter(11,D.Frame^);
    Exit;
  B563:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(3)] := v2;
    begin D.Step(565); goto B565 end;
  B565:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(586); goto B586 end else begin D.Step(570); goto B570 end;
  B570:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(5) * (v1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Check(D.Frame^+6);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 581;
    D.Enter(2,D.Frame^);
    Exit;
  B581:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(565); goto B565 end;
  B586:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 591;
    D.Enter(9,D.Frame^);
    Exit;
  B591:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 593;
    D.Enter(5,D.Frame^);
    Exit;
  B593:
    D.Words[D.Check(D.Frame^+8)] := 65;
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := Ord(v1 >= 65);
    if v2=0 then begin D.Step(627); goto B627 end else begin D.Step(605); goto B605 end;
  B605:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(67);
    PC := 609;
    D.Enter(10,D.Frame^);
    Exit;
  B609:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 = v1);
    if v3=0 then begin D.Step(617); goto B617 end else begin D.Step(613); goto B613 end;
  B613:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 617;
    D.Enter(4,D.Frame^);
    Exit;
  B617:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(605); goto B605 end else begin D.Step(627); goto B627 end;
  B627:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) * (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdQuot);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := LongInt(Int64(7) * (v8));
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v9) - (v10));
    D.Words[D.Check(D.Frame^+5)] := v11;
    v12 := D.Check(D.Frame^+4);
    D.ResultWord(v12);
    PC := 647;
    D.Enter(1,D.Frame^);
    Exit;
  B647:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(546); goto B546 end else begin D.Step(657); goto B657 end;
  B657:
    D.ResultWord(2);
    PC := 661;
    D.Invoke(D.Target(2),5);
    Exit;
  B661:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Pool()+30;
    v7 := D.Reserve(0);
    D.Store(50000);
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := KronosDivide(v8,1000,kdDiv);
    D.Store(v9);
    D.ResultWord(v6);
    D.ResultWord(40);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 687;
    D.Invoke(D.Target(1),5);
    Exit;
  B687:
    D.Release(2);
    v1 := D.Pool()+41;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+13)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(50000000,v3,kdDiv);
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(49);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 708;
    D.Invoke(D.Target(1),5);
    Exit;
  B708:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B711, B712;
  begin
    case PC of
      711: goto B711;
      712: goto B712;
    else D.Trap('invalid continuation') end;
  B711:
    PC := 712;
    D.Enter(12,D.Frame^);
    Exit;
  B712:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    52..80: Routine1;
    81..102: Routine3;
    103..158: Routine5;
    164..164: Routine6;
    178..178: Routine7;
    184..242: Routine4;
    243..243: Routine2;
    258..313: Routine9;
    328..343: Routine10;
    345..409: Routine11;
    411..423: Routine8;
    425..708: Routine12;
    711..712: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
