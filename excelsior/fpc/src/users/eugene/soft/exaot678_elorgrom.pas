unit ExAot678_elorgROM;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from soft/elorgROM.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init678(var Image: TCodeModule);
procedure Run678(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init678(var Image: TCodeModule);
  const DataBytes: array[0..43] of Byte = (
    101,108,111,114,103,82,79,77,0,0,0,0,146,1,0,0,32,0,0,0,112,0,0,0,153,0,0,0,196,0,0,0,
    241,0,0,0,34,1,0,0,44,1,0,0);

  begin with Image do begin
    Name := 'elorgROM'; Path := Name+'.pas';
    Pool := 3; Procs := 8; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 7; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
  end end;

procedure Run678(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B32;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      32: goto B32;
    else D.Trap('invalid continuation') end;
  B32:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := 4095;
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v2)+1)] := 63;
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v3)+2)] := 4095;
    v4 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v4)+3)] := 191;
    v5 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v5)+5)] := 319;
    v6 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v6)+4)] := 383;
    v7 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v7)+7)] := 447;
    v8 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v8)+6)] := 383;
    v9 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v9)+16)] := 8;
    v10 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v10)+17)] := 0;
    v11 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v11)+18)] := 0;
    v12 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v12)+19)] := 0;
    v13 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v13)+20)] := 8;
    v14 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v14)+21)] := 0;
    v15 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v15)+48)] := 255;
    v16 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v16)+80)] := 0;
    v17 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v17)+112)] := 0;
    v18 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v18)+96)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B112, B120, B136, B138, B147;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      112: goto B112;
      120: goto B120;
      136: goto B136;
      138: goto B138;
      147: goto B147;
    else D.Trap('invalid continuation') end;
  B112:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 100000;
    begin D.Step(120); goto B120 end;
  B120:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1610612736);
    v4 := Ord(v3 = 1073741824);
    if v4=0 then begin D.Step(138); goto B138 end else begin D.Step(136); goto B136 end;
  B136:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B138:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(120); goto B120 end else begin D.Step(147); goto B147 end;
  B147:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+96)] := 0;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B153, B167, B176, B186, B195;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      153: goto B153;
      167: goto B167;
      176: goto B176;
      186: goto B186;
      195: goto B195;
    else D.Trap('invalid continuation') end;
  B153:
    D.Reserve(2);
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+96)] := 67108864;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 10;
    begin D.Step(167); goto B167 end;
  B167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(167); goto B167 end else begin D.Step(176); goto B176 end;
  B176:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+96)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 1000;
    begin D.Step(186); goto B186 end;
  B186:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(186); goto B186 end else begin D.Step(195); goto B195 end;
  B195:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B196, B199, B201, B203, B204, B213, B215, B217, B233, B235;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      196: goto B196;
      199: goto B199;
      201: goto B201;
      203: goto B203;
      204: goto B204;
      213: goto B213;
      215: goto B215;
      217: goto B217;
      233: goto B233;
      235: goto B235;
    else D.Trap('invalid continuation') end;
  B196:
    D.Reserve(1);
    PC := 199;
    D.Enter(2,D.Frame^);
    Exit;
  B199:
    v1 := D.Argument();
    if v1=0 then begin D.Step(203); goto B203 end else begin D.Step(201); goto B201 end;
  B201:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B203:
    PC := 204;
    D.Enter(1,D.Frame^);
    Exit;
  B204:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+96)] := 33423360;
    PC := 213;
    D.Enter(2,D.Frame^);
    Exit;
  B213:
    v1 := D.Argument();
    if v1=0 then begin D.Step(217); goto B217 end else begin D.Step(215); goto B215 end;
  B215:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B217:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1610612736);
    v4 := Ord(v3 = 1073741824);
    if v4=0 then begin D.Step(235); goto B235 end else begin D.Step(233); goto B233 end;
  B233:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B235:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+96)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B241, B249, B250, B252, B257, B263, B264, B268, B272, B277;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      241: goto B241;
      249: goto B249;
      250: goto B250;
      252: goto B252;
      257: goto B257;
      263: goto B263;
      264: goto B264;
      268: goto B268;
      272: goto B272;
      277: goto B277;
    else D.Trap('invalid continuation') end;
  B241:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 8;
    begin D.Step(249); goto B249 end;
  B249:
    PC := 250;
    D.Enter(4,D.Frame^);
    Exit;
  B250:
    v1 := D.Argument();
    if v1=0 then begin D.Step(257); goto B257 end else begin D.Step(252); goto B252 end;
  B252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(277); goto B277 end;
  B257:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (3);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(264); goto B264 end else begin D.Step(263); goto B263 end;
  B263:
    PC := 264;
    D.Enter(3,D.Frame^);
    Exit;
  B264:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(272); goto B272 end else begin D.Step(268); goto B268 end;
  B268:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B272:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(249); goto B249 end;
  B277:
    D.ForwardWords(16384,8390656,1024);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B290, B292, B295, B299;
  var v1, v2: LongInt;
  begin
    case PC of
      290: goto B290;
      292: goto B292;
      295: goto B295;
      299: goto B299;
    else D.Trap('invalid continuation') end;
  B290:
    D.Reserve(1);
    begin D.Step(292); goto B292 end;
  B292:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 295;
    D.Enter(5,D.Frame^);
    Exit;
  B295:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(292); goto B292 end else begin D.Step(299); goto B299 end;
  B299:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B300, B401;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34: LongInt;
  begin
    case PC of
      300: goto B300;
      401: goto B401;
    else D.Trap('invalid continuation') end;
  B300:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 16128;
    D.Words[D.Check(D.Frame^+6)] := 16128;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (8));
    D.Words[D.Check(Int64(16128)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (10));
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+3)] := 0;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+2)] := 0;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+5)] := 16383;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Check(Int64(v10)+20);
    D.Words[D.Check(Int64(v9)+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+6)] := 0;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := LongInt(Int64(v15) + (9));
    D.Words[D.Check(Int64(v14)+0)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    D.Words[D.Check(D.Frame^+4)] := v18;
    v19 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v19)],1);
    v20 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v20)+0)] := 5;
    v21 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v21)],1);
    v22 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v22)+0)] := 0;
    v23 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v23)],1);
    v24 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v24)+0)] := 1;
    v25 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v25)],1);
    v26 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v26)+0)] := 0;
    v27 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v27)],1);
    v28 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v28)+0)] := 16384;
    v29 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v29)],1);
    v30 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v30)+0)] := 1024;
    v31 := D.Words[D.Check(D.Frame^+6)];
    v32 := D.Words[D.Check(Int64(v31)+0)];
    v33 := D.Words[D.Check(Int64(v32)+0)];
    D.Words[D.Check(D.Frame^+4)] := v33;
    D.Words[D.Check(Int64(v33)+0)] := 8488384;
    v34 := D.Check(D.Frame^+6);
    D.ResultWord(v34);
    D.ResultWord(v34);
    PC := 401;
    D.TransferProcess();
    Exit;
  B401:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B402, B408, B417, B424, B425, B426, B427;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      402: goto B402;
      408: goto B408;
      417: goto B417;
      424: goto B424;
      425: goto B425;
      426: goto B426;
      427: goto B427;
    else D.Trap('invalid continuation') end;
  B402:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(4)] := 20000;
    begin D.Step(408); goto B408 end;
  B408:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(408); goto B408 end else begin D.Step(417); goto B417 end;
  B417:
    D.Words[D.Global(2)] := 8391680;
    PC := 424;
    D.Enter(3,D.Frame^);
    Exit;
  B424:
    PC := 425;
    D.Enter(6,D.Frame^);
    Exit;
  B425:
    PC := 426;
    D.Enter(6,D.Frame^);
    Exit;
  B426:
    PC := 427;
    D.Enter(7,D.Frame^);
    Exit;
  B427:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    32..32: Routine1;
    112..147: Routine2;
    153..195: Routine3;
    196..235: Routine4;
    241..277: Routine5;
    290..299: Routine6;
    300..401: Routine7;
    402..427: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
