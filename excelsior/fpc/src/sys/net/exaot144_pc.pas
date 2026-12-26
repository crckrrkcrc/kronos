unit ExAot144_pc;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from net/pc.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init144(var Image: TCodeModule);
procedure Run144(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init144(var Image: TCodeModule);
  const DataBytes: array[0..111] of Byte = (
    112,99,0,0,114,119,0,0,97,114,99,48,0,0,0,0,47,100,101,118,47,100,107,53,0,0,0,0,189,2,0,0,
    44,0,0,0,60,0,0,0,120,0,0,0,148,0,0,0,61,1,0,0,36,2,0,0,17,1,0,0,221,0,0,0,
    41,2,0,0,81,2,0,0,21,0,0,0,0,64,0,0,20,0,0,0,0,64,0,0,19,0,0,0,4,0,0,0,
    7,0,0,0,4,0,0,0,6,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'pc'; Path := Name+'.pas';
    Pool := 7; Procs := 11; Code := Procs;
    Multi := 5; Extra := 32780;
    Globals := 30; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 36;
    Imports[2].Target := 46;
    Imports[3].Target := 56;
    Imports[4].Target := 0;
    Imports[5].Target := 141;
    Imports[6].Target := 142;
  end end;

procedure Run144(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B44, B54, B55, B59;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      44: goto B44;
      54: goto B54;
      55: goto B55;
      59: goto B59;
    else D.Trap('invalid continuation') end;
  B44:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(55); goto B55 end else begin D.Step(54); goto B54 end;
  B54:
    D.ReturnFrame();
    Exit;
  B55:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 59;
    D.Invoke(D.Target(3),12);
    Exit;
  B59:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B60, B76, B87, B90;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      60: goto B60;
      76: goto B76;
      87: goto B87;
      90: goto B90;
    else D.Trap('invalid continuation') end;
  B60:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (16));
    D.Words[D.Global(8)] := v3;
    v4 := D.Words[D.Global(9)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := Ord(v3 > v7);
    if v8=0 then begin D.Step(87); goto B87 end else begin D.Step(76); goto B76 end;
  B76:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Global(8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := 1;
    begin D.Step(90); goto B90 end;
  B87:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(90); goto B90 end;
  B90:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Check(Int64(v2)+16);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Global(7)];
    v10 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v9)+2)] := v10;
    v11 := D.Words[D.Global(7)];
    v12 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v11)+3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+5)];
    D.Words[D.Global(10)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := LongInt(Int64(v15) + (5));
    v17 := D.Words[D.Global(8)];
    Inc(D.Words[D.Check(v16)],v17);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B120, B134, B147;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      120: goto B120;
      134: goto B134;
      147: goto B147;
    else D.Trap('invalid continuation') end;
  B120:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(7)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 134;
    D.Invoke(D.Target(2),1);
    Exit;
  B134:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],16);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 147;
    D.Invoke(D.Target(2),1);
    Exit;
  B147:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B148, B162, B164, B208, B212, B214, B218;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      148: goto B148;
      162: goto B162;
      164: goto B164;
      208: goto B208;
      212: goto B212;
      214: goto B214;
      218: goto B218;
    else D.Trap('invalid continuation') end;
  B148:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(164); goto B164 end else begin D.Step(162); goto B162 end;
  B162:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(164); goto B164 end;
  B164:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+12)] := v4;
    D.Words[D.Check(Int64(v4)+3)] := 4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v5)+6)] := 64;
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+5)] := 0;
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v7)+4)] := 16;
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v10)+13)] := 2147483520;
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v11)+2)] := 16;
    v12 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v12)+0)] := 0;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v13)+3)] := v14;
    v15 := D.Words[D.Global(3)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+0)];
    D.Store(v16);
    v17 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v17);
    PC := 208;
    D.IndirectCall();
    Exit;
  B208:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(214); goto B214 end else begin D.Step(212); goto B212 end;
  B212:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B214:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 218;
    D.Invoke(D.Target(3),15);
    Exit;
  B218:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B221, B268;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      221: goto B221;
      268: goto B268;
    else D.Trap('invalid continuation') end;
  B221:
    D.Reserve(1);
    v1 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 16;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Token(0,5);
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Token(0,6);
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Token(0,3);
    D.Words[D.Check(Int64(v7)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Token(0,2);
    D.Words[D.Check(Int64(v9)+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Token(0,1);
    D.Words[D.Check(Int64(v11)+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v13)+8)] := 2147483520;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Global(3)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+0)];
    D.ResultWord(v14);
    D.SaveValues();
    D.Store(v16);
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v17);
    PC := 268;
    D.IndirectCall();
    Exit;
  B268:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B273, B285, B291, B295, B302, B306, B308, B309, B313, B315;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      273: goto B273;
      285: goto B285;
      291: goto B291;
      295: goto B295;
      302: goto B302;
      306: goto B306;
      308: goto B308;
      309: goto B309;
      313: goto B313;
      315: goto B315;
    else D.Trap('invalid continuation') end;
  B273:
    D.SaveValues();
    v1 := D.Global(4);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+1;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 285;
    D.Invoke(D.Target(6),1);
    Exit;
  B285:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(295); goto B295 end else begin D.Step(291); goto B291 end;
  B291:
    v1 := D.ExternalWord(D.Target(6),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B295:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Global(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 302;
    D.Invoke(D.Target(1),3);
    Exit;
  B302:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(308); goto B308 end else begin D.Step(306); goto B306 end;
  B306:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B308:
    PC := 309;
    D.Enter(8,D.Frame^);
    Exit;
  B309:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(315); goto B315 end else begin D.Step(313); goto B313 end;
  B313:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B315:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B317, B327, B328, B334, B335, B344, B360, B361, B367, B368, B374, B375, B381, B382, B388, B393, B394, B417, B418, B425, B426, B432, B436, B442, B449, B456, B461, B463, B466, B472, B480, B482, B485, B499, B508, B511, B521, B532, B541, B542, B545;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      317: goto B317;
      327: goto B327;
      328: goto B328;
      334: goto B334;
      335: goto B335;
      344: goto B344;
      360: goto B360;
      361: goto B361;
      367: goto B367;
      368: goto B368;
      374: goto B374;
      375: goto B375;
      381: goto B381;
      382: goto B382;
      388: goto B388;
      393: goto B393;
      394: goto B394;
      417: goto B417;
      418: goto B418;
      425: goto B425;
      426: goto B426;
      432: goto B432;
      436: goto B436;
      442: goto B442;
      449: goto B449;
      456: goto B456;
      461: goto B461;
      463: goto B463;
      466: goto B466;
      472: goto B472;
      480: goto B480;
      482: goto B482;
      485: goto B485;
      499: goto B499;
      508: goto B508;
      511: goto B511;
      521: goto B521;
      532: goto B532;
      541: goto B541;
      542: goto B542;
      545: goto B545;
    else D.Trap('invalid continuation') end;
  B317:
    D.SaveValues();
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v3 := D.Words[D.Global(5)];
    if v3=0 then begin D.Step(328); goto B328 end else begin D.Step(327); goto B327 end;
  B327:
    D.ReturnFrame();
    Exit;
  B328:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 24);
    if v2=0 then begin D.Step(335); goto B335 end else begin D.Step(334); goto B334 end;
  B334:
    D.ReturnFrame();
    Exit;
  B335:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(24);
    PC := 344;
    D.Invoke(D.Target(2),1);
    Exit;
  B344:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],24);
    v2 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v2)],24);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(361); goto B361 end else begin D.Step(360); goto B360 end;
  B360:
    D.ReturnFrame();
    Exit;
  B361:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(368); goto B368 end else begin D.Step(367); goto B367 end;
  B367:
    D.ReturnFrame();
    Exit;
  B368:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(375); goto B375 end else begin D.Step(374); goto B374 end;
  B374:
    D.ReturnFrame();
    Exit;
  B375:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(382); goto B382 end else begin D.Step(381); goto B381 end;
  B381:
    D.ReturnFrame();
    Exit;
  B382:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(426); goto B426 end else begin D.Step(388); goto B388 end;
  B388:
    D.Words[D.Global(13)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(394); goto B394 end else begin D.Step(393); goto B393 end;
  B393:
    D.ReturnFrame();
    Exit;
  B394:
    D.Words[D.Global(14)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(18)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Global(16)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Global(17)] := v6;
    v7 := Ord(v6 > 65536);
    if v7=0 then begin D.Step(418); goto B418 end else begin D.Step(417); goto B417 end;
  B417:
    D.ReturnFrame();
    Exit;
  B418:
    D.Words[D.Global(5)] := 1;
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    PC := 425;
    D.Invoke(D.Target(3),12);
    Exit;
  B425:
    D.ReturnFrame();
    Exit;
  B426:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(545); goto B545 end else begin D.Step(432); goto B432 end;
  B432:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(466); goto B466 end else begin D.Step(436); goto B436 end;
  B436:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(15)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(461); goto B461 end end else begin D.Step(442); goto B442 end;
  B442:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(16)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(461); goto B461 end end else begin D.Step(449); goto B449 end;
  B449:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(461); goto B461 end end else begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(18)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(461); goto B461 end;
  B461:
    v1 := D.Argument();
    if v1=0 then begin D.Step(499); goto B499 end else begin D.Step(463); goto B463 end;
  B463:
    D.Words[D.Global(13)] := 1;
    D.ReturnFrame();
    Exit;
  B466:
    D.Words[D.Global(14)] := 2;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(480); goto B480 end end else begin D.Step(472); goto B472 end;
  B472:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 65536);
    D.ResultWord(v3);
    begin D.Step(480); goto B480 end;
  B480:
    v1 := D.Argument();
    if v1=0 then begin D.Step(485); goto B485 end else begin D.Step(482); goto B482 end;
  B482:
    D.Words[D.Global(13)] := 1;
    D.ReturnFrame();
    Exit;
  B485:
    D.Words[D.Global(15)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(18)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Global(16)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Global(17)] := v6;
    begin D.Step(499); goto B499 end;
  B499:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(17)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(511); goto B511 end else begin D.Step(508); goto B508 end;
  B508:
    D.Words[D.Global(13)] := 1;
    D.ReturnFrame();
    Exit;
  B511:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 521;
    D.Invoke(D.Target(2),1);
    Exit;
  B521:
    v1 := D.Global(15);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Global(17)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(542); goto B542 end else begin D.Step(532); goto B532 end;
  B532:
    D.Words[D.Global(5)] := 1;
    D.Words[D.Global(13)] := 1;
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    PC := 541;
    D.Invoke(D.Target(3),12);
    Exit;
  B541:
    D.ReturnFrame();
    Exit;
  B542:
    D.Words[D.Global(13)] := 0;
    D.ReturnFrame();
    Exit;
  B545:
    D.Words[D.Global(13)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B548;
  var v1, v2: LongInt;
  begin
    case PC of
      548: goto B548;
    else D.Trap('invalid continuation') end;
  B548:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B553, B565, B572, B581, B585, B589, B592;
  var v1, v2: LongInt;
  begin
    case PC of
      553: goto B553;
      565: goto B565;
      572: goto B572;
      581: goto B581;
      585: goto B585;
      589: goto B589;
      592: goto B592;
    else D.Trap('invalid continuation') end;
  B553:
    D.Reserve(1);
    D.Words[D.Global(13)] := 1;
    D.Words[D.Global(5)] := 0;
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 565;
    D.Invoke(D.Target(3),11);
    Exit;
  B565:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 572;
    D.Invoke(D.Target(3),11);
    Exit;
  B572:
    v1 := D.Pool()+2;
    v2 := D.Pool()+4;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 581;
    D.Enter(7,D.Frame^);
    Exit;
  B581:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(589); goto B589 end else begin D.Step(585); goto B585 end;
  B585:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B589:
    PC := 592;
    D.Invoke(D.Target(5),8);
    Exit;
  B592:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B593, B595, B600, B611, B618, B623, B630, B637, B645, B648, B652, B657, B664, B669, B676, B683, B690, B693, B697;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      593: goto B593;
      595: goto B595;
      600: goto B600;
      611: goto B611;
      618: goto B618;
      623: goto B623;
      630: goto B630;
      637: goto B637;
      645: goto B645;
      648: goto B648;
      652: goto B652;
      657: goto B657;
      664: goto B664;
      669: goto B669;
      676: goto B676;
      683: goto B683;
      690: goto B690;
      693: goto B693;
      697: goto B697;
    else D.Trap('invalid continuation') end;
  B593:
    D.Reserve(3);
    begin D.Step(595); goto B595 end;
  B595:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    PC := 600;
    D.Invoke(D.Target(3),15);
    Exit;
  B600:
    v1 := D.Words[D.Global(18)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(652); goto B652 end else begin D.Step(611); goto B611 end;
  B611:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 618;
    D.Invoke(D.Target(6),16);
    Exit;
  B618:
    v1 := D.ExternalWord(D.Target(6),8);
    if v1=0 then begin D.Step(648); goto B648 end else begin D.Step(623); goto B623 end;
  B623:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 630;
    D.Invoke(D.Target(6),30);
    Exit;
  B630:
    D.Words[D.Global(5)] := 0;
    v1 := D.ExternalWord(D.Target(6),8);
    if v1=0 then begin D.Step(595); goto B595 end else begin D.Step(637); goto B637 end;
  B637:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(200);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 645;
    D.Enter(4,D.Frame^);
    Exit;
  B645:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(595); goto B595 end;
  B648:
    D.Words[D.Global(5)] := 0;
    begin D.Step(595); goto B595 end;
  B652:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(697); goto B697 end else begin D.Step(657); goto B657 end;
  B657:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 664;
    D.Invoke(D.Target(6),16);
    Exit;
  B664:
    v1 := D.ExternalWord(D.Target(6),8);
    if v1=0 then begin D.Step(693); goto B693 end else begin D.Step(669); goto B669 end;
  B669:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(21)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 676;
    D.Invoke(D.Target(6),31);
    Exit;
  B676:
    D.Words[D.Global(5)] := 0;
    v1 := D.ExternalWord(D.Target(6),8);
    if v1=0 then begin D.Step(595); goto B595 end else begin D.Step(683); goto B683 end;
  B683:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(2147483520);
    D.ResultWord(200);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 690;
    D.Enter(4,D.Frame^);
    Exit;
  B690:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(595); goto B595 end;
  B693:
    D.Words[D.Global(5)] := 0;
    begin D.Step(595); goto B595 end;
  B697:
    D.Words[D.Global(5)] := 0;
    begin D.Step(595); goto B595 end;
  end;
  procedure Routine0;
  label B701, B710, B711;
  begin
    case PC of
      701: goto B701;
      710: goto B710;
      711: goto B711;
    else D.Trap('invalid continuation') end;
  B701:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(2)] := 65535;
    PC := 710;
    D.Enter(9,D.Frame^);
    Exit;
  B710:
    PC := 711;
    D.Enter(10,D.Frame^);
    Exit;
  B711:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    44..59: Routine1;
    60..90: Routine2;
    120..147: Routine3;
    148..218: Routine4;
    221..268: Routine8;
    273..315: Routine7;
    317..545: Routine5;
    548..548: Routine6;
    553..592: Routine9;
    593..697: Routine10;
    701..711: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
