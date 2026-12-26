unit ExAot153_dryStone;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from test/dryStone.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init153(var Image: TCodeModule);
procedure Run153(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init153(var Image: TCodeModule);
  const DataBytes: array[0..215] of Byte = (
    100,114,121,83,116,111,110,101,0,0,0,0,12,1,0,0,16,1,0,0,30,1,0,0,42,1,0,0,34,1,0,0,
    68,72,82,89,83,84,79,78,69,32,80,82,79,71,82,65,77,44,32,83,79,77,69,32,83,84,82,73,78,71,0,0,
    68,72,82,89,83,84,79,78,69,32,80,82,79,71,82,65,77,44,32,50,39,78,68,32,83,84,82,73,78,71,0,0,
    148,5,0,0,86,5,0,0,80,0,0,0,96,0,0,0,106,0,0,0,43,1,0,0,135,0,0,0,238,0,0,0,
    157,0,0,0,218,0,0,0,232,0,0,0,244,1,0,0,58,1,0,0,155,1,0,0,172,1,0,0,4,2,0,0,
    224,2,0,0,109,5,0,0,110,5,0,0,123,5,0,0,14,0,0,0,0,4,0,0,13,0,0,0,12,0,0,0,
    12,0,0,0,12,0,0,0,9,0,0,0,41,10,0,0,8,0,0,0,51,0,0,0);

  begin with Image do begin
    Name := 'dryStone'; Path := Name+'.pas';
    Pool := 24; Procs := 20; Code := Procs;
    Multi := 5; Extra := 3700;
    Globals := 21; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
  end end;

procedure Run153(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B80;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      80: goto B80;
    else D.Trap('invalid continuation') end;
  B80:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) - (1));
    D.ForwardWords(v5,v6,v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B96, B105;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      96: goto B96;
      105: goto B105;
    else D.Trap('invalid continuation') end;
  B96:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 105;
    D.Enter(2,D.Frame^);
    Exit;
  B105:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B106, B114, B120, B130, B134;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      106: goto B106;
      114: goto B114;
      120: goto B120;
      130: goto B130;
      134: goto B134;
    else D.Trap('invalid continuation') end;
  B106:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (10));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(114); goto B114 end;
  B114:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 65);
    if v2=0 then begin D.Step(130); goto B130 end else begin D.Step(120); goto B120 end;
  B120:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(Int64(v2)+0)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(130); goto B130 end;
  B130:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(114); goto B114 end else begin D.Step(134); goto B134 end;
  B134:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B135, B141, B147, B150, B156;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      135: goto B135;
      141: goto B141;
      147: goto B147;
      150: goto B150;
      156: goto B156;
    else D.Trap('invalid continuation') end;
  B135:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(147); goto B147 end else begin D.Step(141); goto B141 end;
  B141:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(150); goto B150 end;
  B147:
    D.Words[D.Global(4)] := 100;
    begin D.Step(150); goto B150 end;
  B150:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(10)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 156;
    D.Enter(5,D.Frame^);
    Exit;
  B156:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B157, B180, B186, B197, B211, B212;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      157: goto B157;
      180: goto B180;
      186: goto B186;
      197: goto B197;
      211: goto B211;
      212: goto B212;
    else D.Trap('invalid continuation') end;
  B157:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(10)];
    D.ForwardWords(v3,v4,12);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+3)] := 5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.Words[D.Check(Int64(v7)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.Words[D.Check(Int64(v11)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    D.ResultWord(v16);
    PC := 180;
    D.Enter(6,D.Frame^);
    Exit;
  B180:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(212); goto B212 end else begin D.Step(186); goto B186 end;
  B186:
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
    PC := 197;
    D.Enter(7,D.Frame^);
    Exit;
  B197:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(10)];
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
    PC := 211;
    D.Enter(5,D.Frame^);
    Exit;
  B211:
    D.ReturnFrame();
    Exit;
  B212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ForwardWords(v1,v2,12);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B218;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      218: goto B218;
    else D.Trap('invalid continuation') end;
  B218:
    D.Reserve(1);
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 65);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v3=0);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.Words[D.Global(7)] := 66;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B232;
  begin
    case PC of
      232: goto B232;
    else D.Trap('invalid continuation') end;
  B232:
    D.Words[D.Global(6)] := 65;
    D.Words[D.Global(5)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B238, B253, B256, B259, B265, B268, B272, B278, B282, B286, B290, B294, B298;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      238: goto B238;
      253: goto B253;
      256: goto B256;
      259: goto B259;
      265: goto B265;
      268: goto B268;
      272: goto B272;
      278: goto B278;
      282: goto B282;
      286: goto B286;
      290: goto B290;
      294: goto B294;
      298: goto B298;
    else D.Trap('invalid continuation') end;
  B238:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+3;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>4) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    PC := 253;
    D.Enter(11,D.Frame^);
    Exit;
  B253:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(259); goto B259 end else begin D.Step(256); goto B256 end;
  B256:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(259); goto B259 end;
  B259:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(294); goto B294 end else begin D.Step(265); goto B265 end;
  B265:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B268:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B272:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 > 100);
    if v2=0 then begin D.Step(282); goto B282 end else begin D.Step(278); goto B278 end;
  B278:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B282:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B286:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B290:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B294:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B298:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B299;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      299: goto B299;
    else D.Trap('invalid continuation') end;
  B299:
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
  procedure Routine12;
  label B314, B362, B387;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      314: goto B314;
      362: goto B362;
      387: goto B387;
    else D.Trap('invalid continuation') end;
  B314:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (5));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>50) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (1));
    if (v8<0) or (v8>50) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    if (v10<0) or (v10>50) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v9)+(v10))];
    D.Words[D.Check(Int64(v6)+(v8))] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Check(Int64(v13)+30);
    if (v14<0) or (v14>50) then D.Trap('range');
    v15 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+(v14))] := v15;
    v16 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(D.Frame^+10)] := v18;
    v19 := Ord(v16 <= v18);
    if v19=0 then begin D.Step(387); goto B387 end else begin D.Step(362); goto B362 end;
  B362:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>50) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*51);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>50) then D.Trap('range');
    v6 := LongInt(Int64(v3) + (v5));
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(362); goto B362 end else begin D.Step(387); goto B387 end;
  B387:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v2)+20);
    if (v3<0) or (v3>50) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v3)*51);
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>50) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    if (v7<0) or (v7>50) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.Words[D.Check(Int64(v4)+(v5))] := v8;
    D.Words[D.Global(4)] := 5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B411, B424, B426;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      411: goto B411;
      424: goto B424;
      426: goto B426;
    else D.Trap('invalid continuation') end;
  B411:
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
    if v5=0 then begin D.Step(426); goto B426 end else begin D.Step(424); goto B424 end;
  B424:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B426:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B428, B434, B439, B454, B457, B465, B476, B478, B484, B486, B492, B498;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      428: goto B428;
      434: goto B434;
      439: goto B439;
      454: goto B454;
      457: goto B457;
      465: goto B465;
      476: goto B476;
      478: goto B478;
      484: goto B484;
      486: goto B486;
      492: goto B492;
      498: goto B498;
    else D.Trap('invalid continuation') end;
  B428:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(434); goto B434 end;
  B434:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 1);
    if v2=0 then begin D.Step(465); goto B465 end else begin D.Step(439); goto B439 end;
  B439:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>30) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    if (v6<0) or (v6>30) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v6)];
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 454;
    D.Enter(13,D.Frame^);
    Exit;
  B454:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(434); goto B434 end else begin D.Step(457); goto B457 end;
  B457:
    D.Words[D.Check(D.Frame^+7)] := 65;
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(434); goto B434 end;
  B465:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 87);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v3 <= 90);
    v5 := v2 and (v4);
    if v5=0 then begin D.Step(478); goto B478 end else begin D.Step(476); goto B476 end;
  B476:
    D.Words[D.Check(D.Frame^+6)] := 7;
    begin D.Step(478); goto B478 end;
  B478:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 88);
    if v2=0 then begin D.Step(486); goto B486 end else begin D.Step(484); goto B484 end;
  B484:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B486:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(498); goto B498 end else begin D.Step(492); goto B492 end;
  B492:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],7);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B498:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B500, B512, B514;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      500: goto B500;
      512: goto B512;
      514: goto B514;
    else D.Trap('invalid continuation') end;
  B500:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>4) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(514); goto B514 end else begin D.Step(512); goto B512 end;
  B512:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B514:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B516, B528, B533, B536, B543, B546, B579, B589, B608, B609, B610, B625, B627, B632, B643, B648, B653, B655, B667, B671, B675, B679, B689, B709, B719;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      516: goto B516;
      528: goto B528;
      533: goto B533;
      536: goto B536;
      543: goto B543;
      546: goto B546;
      579: goto B579;
      589: goto B589;
      608: goto B608;
      609: goto B609;
      610: goto B610;
      625: goto B625;
      627: goto B627;
      632: goto B632;
      643: goto B643;
      648: goto B648;
      653: goto B653;
      655: goto B655;
      667: goto B667;
      671: goto B671;
      675: goto B675;
      679: goto B679;
      689: goto B689;
      709: goto B709;
      719: goto B719;
    else D.Trap('invalid continuation') end;
  B516:
    D.Reserve(14);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Global(8)];
    D.ResultWord(v3);
    D.ResultWord(50);
    PC := 528;
    D.Enter(3,D.Frame^);
    Exit;
  B528:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ResultWord(2600);
    PC := 533;
    D.Enter(3,D.Frame^);
    Exit;
  B533:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 536;
    D.Enter(3,D.Frame^);
    Exit;
  B536:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Global(11)] := v1;
    v2 := D.Words[D.Global(13)];
    D.Words[D.Global(10)] := v2;
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 543;
    D.Enter(2,D.Frame^);
    Exit;
  B543:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 546;
    D.Enter(2,D.Frame^);
    Exit;
  B546:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v4)+2)] := 2;
    v5 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v5)+3)] := 40;
    v6 := D.Words[D.Global(10)];
    v7 := LongInt(Int64(v6) + (4));
    v8 := D.Pool()+8;
    D.ForwardWords(v7,v8,8);
    v9 := D.Words[D.Global(2)];
    v10 := LongInt(Int64(v9) * (20));
    D.Words[D.Check(D.Frame^+12)] := v10;
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 4999;
    begin D.Step(579); goto B579 end;
  B579:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(579); goto B579 end else begin D.Step(589); goto B589 end;
  B589:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) * (20));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Global(2)];
    v6 := LongInt(Int64(v5) * (20));
    D.Words[D.Check(D.Frame^+12)] := v6;
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 4999;
    begin D.Step(608); goto B608 end;
  B608:
    PC := 609;
    D.Enter(10,D.Frame^);
    Exit;
  B609:
    PC := 610;
    D.Enter(9,D.Frame^);
    Exit;
  B610:
    D.Words[D.Check(D.Frame^+4)] := 2;
    D.Words[D.Check(D.Frame^+5)] := 3;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+16;
    D.ForwardWords(v1,v2,8);
    D.Words[D.Check(D.Frame^+9)] := 1;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 625;
    D.Enter(14,D.Frame^);
    Exit;
  B625:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(5)] := v2;
    begin D.Step(627); goto B627 end;
  B627:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(648); goto B648 end else begin D.Step(632); goto B632 end;
  B632:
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
    PC := 643;
    D.Enter(5,D.Frame^);
    Exit;
  B643:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(627); goto B627 end;
  B648:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 653;
    D.Enter(12,D.Frame^);
    Exit;
  B653:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    PC := 655;
    D.Enter(8,D.Frame^);
    Exit;
  B655:
    D.Words[D.Check(D.Frame^+8)] := 65;
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := Ord(v1 >= 65);
    if v2=0 then begin D.Step(689); goto B689 end else begin D.Step(667); goto B667 end;
  B667:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(67);
    PC := 671;
    D.Enter(13,D.Frame^);
    Exit;
  B671:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 = v1);
    if v3=0 then begin D.Step(679); goto B679 end else begin D.Step(675); goto B675 end;
  B675:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 679;
    D.Enter(7,D.Frame^);
    Exit;
  B679:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(667); goto B667 end else begin D.Step(689); goto B689 end;
  B689:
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
    PC := 709;
    D.Enter(4,D.Frame^);
    Exit;
  B709:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(608); goto B608 end else begin D.Step(719); goto B719 end;
  B719:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) * (20));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+13)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(5000000,v7,kdDiv);
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B736, B746, B1010, B1023, B1287;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80, v81, v82, v83, v84, v85, v86, v87, v88, v89, v90, v91, v92, v93, v94, v95, v96, v97, v98, v99, v100, v101, v102, v103, v104, v105, v106, v107, v108, v109, v110, v111, v112, v113, v114, v115, v116, v117, v118, v119, v120, v121, v122, v123, v124, v125, v126, v127, v128, v129, v130, v131: LongInt;
  begin
    case PC of
      736: goto B736;
      746: goto B746;
      1010: goto B1010;
      1023: goto B1023;
      1287: goto B1287;
    else D.Trap('invalid continuation') end;
  B736:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 24576;
    begin D.Step(746); goto B746 end;
  B746:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(746); goto B746 end else begin D.Step(1010); goto B1010 end;
  B1010:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (20));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 24576;
    begin D.Step(1023); goto B1023 end;
  B1023:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := D.Words[D.Check(D.Frame^+4)];
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := D.Words[D.Check(D.Frame^+4)];
    v28 := D.Words[D.Check(D.Frame^+4)];
    v29 := D.Words[D.Check(D.Frame^+4)];
    v30 := D.Words[D.Check(D.Frame^+4)];
    v31 := D.Words[D.Check(D.Frame^+4)];
    v32 := D.Words[D.Check(D.Frame^+4)];
    v33 := D.Words[D.Check(D.Frame^+4)];
    v34 := D.Words[D.Check(D.Frame^+4)];
    v35 := D.Words[D.Check(D.Frame^+4)];
    v36 := D.Words[D.Check(D.Frame^+4)];
    v37 := D.Words[D.Check(D.Frame^+4)];
    v38 := D.Words[D.Check(D.Frame^+4)];
    v39 := D.Words[D.Check(D.Frame^+4)];
    v40 := D.Words[D.Check(D.Frame^+4)];
    v41 := D.Words[D.Check(D.Frame^+4)];
    v42 := D.Words[D.Check(D.Frame^+4)];
    v43 := D.Words[D.Check(D.Frame^+4)];
    v44 := D.Words[D.Check(D.Frame^+4)];
    v45 := D.Words[D.Check(D.Frame^+4)];
    v46 := D.Words[D.Check(D.Frame^+4)];
    v47 := D.Words[D.Check(D.Frame^+4)];
    v48 := D.Words[D.Check(D.Frame^+4)];
    v49 := D.Words[D.Check(D.Frame^+4)];
    v50 := D.Words[D.Check(D.Frame^+4)];
    v51 := D.Words[D.Check(D.Frame^+4)];
    v52 := D.Words[D.Check(D.Frame^+4)];
    v53 := D.Words[D.Check(D.Frame^+4)];
    v54 := D.Words[D.Check(D.Frame^+4)];
    v55 := D.Words[D.Check(D.Frame^+4)];
    v56 := D.Words[D.Check(D.Frame^+4)];
    v57 := D.Words[D.Check(D.Frame^+4)];
    v58 := D.Words[D.Check(D.Frame^+4)];
    v59 := D.Words[D.Check(D.Frame^+4)];
    v60 := D.Words[D.Check(D.Frame^+4)];
    v61 := D.Words[D.Check(D.Frame^+4)];
    v62 := D.Words[D.Check(D.Frame^+4)];
    v63 := D.Words[D.Check(D.Frame^+4)];
    v64 := D.Words[D.Check(D.Frame^+4)];
    v65 := D.Words[D.Check(D.Frame^+4)];
    v66 := D.Words[D.Check(D.Frame^+4)];
    v67 := D.Words[D.Check(D.Frame^+4)];
    v68 := D.Words[D.Check(D.Frame^+4)];
    v69 := D.Words[D.Check(D.Frame^+4)];
    v70 := D.Words[D.Check(D.Frame^+4)];
    v71 := D.Words[D.Check(D.Frame^+4)];
    v72 := D.Words[D.Check(D.Frame^+4)];
    v73 := D.Words[D.Check(D.Frame^+4)];
    v74 := D.Words[D.Check(D.Frame^+4)];
    v75 := D.Words[D.Check(D.Frame^+4)];
    v76 := D.Words[D.Check(D.Frame^+4)];
    v77 := D.Words[D.Check(D.Frame^+4)];
    v78 := D.Words[D.Check(D.Frame^+4)];
    v79 := D.Words[D.Check(D.Frame^+4)];
    v80 := D.Words[D.Check(D.Frame^+4)];
    v81 := D.Words[D.Check(D.Frame^+4)];
    v82 := D.Words[D.Check(D.Frame^+4)];
    v83 := D.Words[D.Check(D.Frame^+4)];
    v84 := D.Words[D.Check(D.Frame^+4)];
    v85 := D.Words[D.Check(D.Frame^+4)];
    v86 := D.Words[D.Check(D.Frame^+4)];
    v87 := D.Words[D.Check(D.Frame^+4)];
    v88 := D.Words[D.Check(D.Frame^+4)];
    v89 := D.Words[D.Check(D.Frame^+4)];
    v90 := D.Words[D.Check(D.Frame^+4)];
    v91 := D.Words[D.Check(D.Frame^+4)];
    v92 := D.Words[D.Check(D.Frame^+4)];
    v93 := D.Words[D.Check(D.Frame^+4)];
    v94 := D.Words[D.Check(D.Frame^+4)];
    v95 := D.Words[D.Check(D.Frame^+4)];
    v96 := D.Words[D.Check(D.Frame^+4)];
    v97 := D.Words[D.Check(D.Frame^+4)];
    v98 := D.Words[D.Check(D.Frame^+4)];
    v99 := D.Words[D.Check(D.Frame^+4)];
    v100 := D.Words[D.Check(D.Frame^+4)];
    v101 := D.Words[D.Check(D.Frame^+4)];
    v102 := D.Words[D.Check(D.Frame^+4)];
    v103 := D.Words[D.Check(D.Frame^+4)];
    v104 := D.Words[D.Check(D.Frame^+4)];
    v105 := D.Words[D.Check(D.Frame^+4)];
    v106 := D.Words[D.Check(D.Frame^+4)];
    v107 := D.Words[D.Check(D.Frame^+4)];
    v108 := D.Words[D.Check(D.Frame^+4)];
    v109 := D.Words[D.Check(D.Frame^+4)];
    v110 := D.Words[D.Check(D.Frame^+4)];
    v111 := D.Words[D.Check(D.Frame^+4)];
    v112 := D.Words[D.Check(D.Frame^+4)];
    v113 := D.Words[D.Check(D.Frame^+4)];
    v114 := D.Words[D.Check(D.Frame^+4)];
    v115 := D.Words[D.Check(D.Frame^+4)];
    v116 := D.Words[D.Check(D.Frame^+4)];
    v117 := D.Words[D.Check(D.Frame^+4)];
    v118 := D.Words[D.Check(D.Frame^+4)];
    v119 := D.Words[D.Check(D.Frame^+4)];
    v120 := D.Words[D.Check(D.Frame^+4)];
    v121 := D.Words[D.Check(D.Frame^+4)];
    v122 := D.Words[D.Check(D.Frame^+4)];
    v123 := D.Words[D.Check(D.Frame^+4)];
    v124 := D.Words[D.Check(D.Frame^+4)];
    v125 := D.Words[D.Check(D.Frame^+4)];
    v126 := D.Words[D.Check(D.Frame^+4)];
    v127 := D.Words[D.Check(D.Frame^+4)];
    v128 := D.Words[D.Check(D.Frame^+4)];
    v129 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v129)],1);
    v130 := D.Words[D.Check(D.Frame^+6)];
    v131 := Ord(v130=0);
    if v131=0 then begin D.Step(1023); goto B1023 end else begin D.Step(1287); goto B1287 end;
  B1287:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (20));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(12515328,v6,kdDiv);
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(1000000,v7,kdDiv);
    D.Words[D.Check(Int64(v5)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := LongInt(Cardinal(v12) shl (7 and 31));
    v14 := LongInt(Int64(v13) + (v13));
    v15 := LongInt(Int64(3145728) + (v14));
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := LongInt(Int64(v16) - (v17));
    if v18=0 then D.Trap('division by zero');
    v19 := KronosDivide(v15,v18,kdDiv);
    if v19=0 then D.Trap('division by zero');
    v20 := KronosDivide(1000000,v19,kdDiv);
    D.Words[D.Check(Int64(v9)+0)] := v20;
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := LongInt(Int64(v21) * (3));
    v23 := SarLongInt(v22,1 and 31);
    v24 := D.Words[D.Check(D.Frame^+8)];
    v25 := SarLongInt(v24,1 and 31);
    v26 := LongInt(Int64(v23) - (v25));
    D.Words[D.Check(D.Frame^+7)] := v26;
    v27 := D.Words[D.Check(D.Frame^+5)];
    v28 := D.Words[D.Check(D.Frame^+7)];
    v29 := LongInt(Cardinal(v28) shl (7 and 31));
    v30 := LongInt(Int64(v29) + (v29));
    v31 := LongInt(Int64(10297344) + (v30));
    v32 := D.Words[D.Check(D.Frame^+7)];
    if v32=0 then D.Trap('division by zero');
    v33 := KronosDivide(v31,v32,kdDiv);
    if v33=0 then D.Trap('division by zero');
    v34 := KronosDivide(1000000,v33,kdDiv);
    D.Words[D.Check(Int64(v27)+0)] := v34;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1366, B1380, B1386;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1366: goto B1366;
      1380: goto B1380;
      1386: goto B1386;
    else D.Trap('invalid continuation') end;
  B1366:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Mask^;
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := v4 or (2);
    D.Mask^ := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.SaveValues();
    PC := 1380;
    D.Enter(15,D.Frame^);
    Exit;
  B1380:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1386;
    D.Enter(16,D.Frame^);
    Exit;
  B1386:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1389;
  begin
    case PC of
      1389: goto B1389;
    else D.Trap('invalid continuation') end;
  B1389:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1390, B1396, B1401;
  var v1, v2: LongInt;
  begin
    case PC of
      1390: goto B1390;
      1396: goto B1396;
      1401: goto B1401;
    else D.Trap('invalid continuation') end;
  B1390:
    v1 := D.Global(2);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    D.Store(v2);
    PC := 1396;
    D.IndirectCall();
    Exit;
  B1396:
    v1 := D.Global(16);
    v2 := D.Global(15);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1401;
    D.TransferProcess();
    Exit;
  B1401:
    begin D.Step(1390); goto B1390 end;
  end;
  procedure Routine19;
  label B1403;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1403: goto B1403;
    else D.Trap('invalid continuation') end;
  B1403:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (16777215);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := SarLongInt(v6,24 and 31);
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1428, B1444, B1490, B1536;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1428: goto B1428;
      1444: goto B1444;
      1490: goto B1490;
      1536: goto B1536;
    else D.Trap('invalid continuation') end;
  B1428:
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    v1 := D.Token(0,17);
    D.Words[D.Global(3)] := v1;
    D.Words[D.Global(2)] := 0;
    v2 := D.Mask^;
    v3 := v2 and (3);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1536); goto B1536 end else begin D.Step(1444); goto B1444 end;
  B1444:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Global(16)] := v1;
    D.Words[D.Global(18)] := 2;
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(2)+0)] := v2;
    v3 := D.Global(18);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Global(18)];
    v5 := D.Global(15);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Global(16)];
    D.Words[D.Global(18)] := v6;
    v7 := D.Global(0);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Global(18);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Global(18)];
    v10 := D.Words[D.Global(14)];
    v11 := D.Check(Int64(v10)+16);
    D.Words[D.Check(Int64(v9)+0)] := v11;
    v12 := D.Global(18);
    Inc(D.Words[D.Check(v12)],1);
    v13 := D.Words[D.Global(18)];
    D.ResultWord(v13);
    D.SaveValues();
    v14 := D.Token(0,18);
    D.ResultWord(v14);
    PC := 1490;
    D.Enter(19,D.Frame^);
    Exit;
  B1490:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Global(18);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Global(18);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Global(18)];
    v8 := D.Words[D.Global(14)];
    v9 := D.Check(Int64(v8)+16);
    v10 := LongInt(Int64(v9) + (6));
    D.Words[D.Check(Int64(v7)+0)] := v10;
    v11 := D.Words[D.Global(18)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Global(17)] := v12;
    v13 := D.Global(18);
    Inc(D.Words[D.Check(v13)],1);
    v14 := D.Global(17);
    Dec(D.Words[D.Check(v14)],1);
    v15 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v15)+0)] := 0;
    v16 := D.Words[D.Global(18)];
    v17 := D.Words[D.Global(14)];
    v18 := LongInt(Int64(v17) + (1024));
    v19 := LongInt(Int64(v18) - (16));
    D.Words[D.Check(Int64(v16)+0)] := v19;
    begin D.Step(1536); goto B1536 end;
  B1536:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    80..80: Routine2;
    96..105: Routine3;
    106..134: Routine4;
    135..156: Routine6;
    157..212: Routine8;
    218..218: Routine9;
    232..232: Routine10;
    238..298: Routine7;
    299..299: Routine5;
    314..387: Routine12;
    411..426: Routine13;
    428..498: Routine14;
    500..514: Routine11;
    516..719: Routine15;
    736..1287: Routine16;
    1366..1386: Routine1;
    1389..1389: Routine17;
    1390..1401: Routine18;
    1403..1403: Routine19;
    1428..1536: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
