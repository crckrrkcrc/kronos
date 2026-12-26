unit ExAot213_inGen;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/inGen.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init213(var Image: TCodeModule);
procedure Run213(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init213(var Image: TCodeModule);
  const DataBytes: array[0..931] of Byte = (
    105,110,71,101,110,0,0,0,12,1,0,0,24,1,0,0,65,1,0,0,12,1,0,0,29,2,0,0,41,2,0,0,
    54,2,0,0,35,2,0,0,54,2,0,0,47,2,0,0,105,109,112,111,114,116,32,111,98,106,101,99,116,44,32,105,
    108,108,101,103,97,108,32,109,111,100,101,0,42,3,0,0,82,4,0,0,170,2,0,0,170,2,0,0,226,2,0,0,
    82,4,0,0,82,4,0,0,226,2,0,0,226,2,0,0,82,4,0,0,82,4,0,0,226,2,0,0,226,2,0,0,
    82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,226,2,0,0,82,4,0,0,82,4,0,0,82,4,0,0,
    82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,
    82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,
    82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,
    82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,
    82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,
    82,4,0,0,82,4,0,0,82,4,0,0,82,4,0,0,132,3,0,0,101,120,112,111,114,116,32,111,98,106,101,99,
    116,44,32,105,108,108,101,103,97,108,32,109,111,100,101,32,37,100,0,0,76,5,0,0,129,5,0,0,20,5,0,0,
    20,5,0,0,38,5,0,0,129,5,0,0,129,5,0,0,38,5,0,0,38,5,0,0,129,5,0,0,129,5,0,0,
    38,5,0,0,38,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,38,5,0,0,129,5,0,0,
    129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,
    129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,
    129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,
    129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,
    129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,
    129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,129,5,0,0,111,5,0,0,73,47,79,32,
    101,114,114,111,114,44,32,102,105,108,101,58,32,34,37,115,34,0,0,0,84,111,111,32,108,97,114,103,101,32,103,108,
    111,98,97,108,32,100,97,116,97,32,115,101,103,109,101,110,116,46,0,0,84,111,111,32,108,97,114,103,101,32,99,111,
    100,101,32,115,101,103,109,101,110,116,46,0,119,0,0,0,37,115,46,109,0,0,0,0,67,79,68,69,0,0,0,0,
    68,65,84,65,0,0,0,0,83,84,65,67,75,0,0,0,67,79,68,69,0,0,0,0,68,65,84,65,0,0,0,0,
    15,14,0,0,54,14,0,0,233,13,0,0,105,108,108,101,103,97,108,32,110,97,109,101,0,0,0,0,112,114,111,99,
    101,100,117,114,101,32,37,100,32,105,115,32,110,111,116,32,100,101,99,108,97,114,101,100,92,110,0,0,75,17,0,0,
    96,0,0,0,116,0,0,0,177,0,0,0,216,0,0,0,153,1,0,0,55,2,0,0,8,2,0,0,92,4,0,0,
    144,5,0,0,8,6,0,0,109,8,0,0,250,6,0,0,15,7,0,0,47,7,0,0,112,7,0,0,144,7,0,0,
    189,7,0,0,237,7,0,0,76,8,0,0,200,14,0,0,228,15,0,0,114,16,0,0,130,16,0,0,6,0,0,0,
    3,0,0,0);

  begin with Image do begin
    Name := 'inGen'; Path := Name+'.pas';
    Pool := 207; Procs := 24; Code := Procs;
    Multi := 1; Extra := 3;
    Globals := 25; SetLength(Imports,15);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 215;
    Imports[1].Target := 212;
    Imports[2].Target := 207;
    Imports[3].Target := 216;
    Imports[4].Target := 232;
    Imports[5].Target := 233;
    Imports[6].Target := 214;
    Imports[7].Target := 209;
    Imports[8].Target := 34;
    Imports[9].Target := 35;
    Imports[10].Target := 36;
    Imports[11].Target := 234;
    Imports[12].Target := 231;
    Imports[13].Target := 226;
    Imports[14].Target := 227;
  end end;

procedure Run213(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B96, B113;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      96: goto B96;
      113: goto B113;
    else D.Trap('invalid continuation') end;
  B96:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Store(0);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.ExternalWord(D.Target(1),10);
    D.Store(v9);
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 113;
    D.IndirectCall();
    Exit;
  B113:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B116, B119, B127, B133, B140, B148, B156, B176;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      116: goto B116;
      119: goto B119;
      127: goto B127;
      133: goto B133;
      140: goto B140;
      148: goto B148;
      156: goto B156;
      176: goto B176;
    else D.Trap('invalid continuation') end;
  B116:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(119); goto B119 end;
  B119:
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(176); goto B176 end else begin D.Step(127); goto B127 end;
  B127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    if v3=0 then begin D.Step(176); goto B176 end else begin D.Step(133); goto B133 end;
  B133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := Ord(v3 <= 8);
    if v4=0 then begin D.Step(176); goto B176 end else begin D.Step(140); goto B140 end;
  B140:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(v3 < 2);
    if v4=0 then begin D.Step(176); goto B176 end else begin D.Step(148); goto B148 end;
  B148:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(Int64(v2)+16);
    Inc(D.Words[D.Check(v3)],1);
    PC := 156;
    D.Invoke(D.Target(14),1);
    Exit;
  B156:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ForwardWords(v1,v3,19);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v7)+18)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v9)+17)] := 2147483520;
    begin D.Step(176); goto B176 end;
  B176:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B177, B182, B188, B195, B200, B202, B203, B215;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      177: goto B177;
      182: goto B182;
      188: goto B188;
      195: goto B195;
      200: goto B200;
      202: goto B202;
      203: goto B203;
      215: goto B215;
    else D.Trap('invalid continuation') end;
  B177:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 10;
    begin D.Step(182); goto B182 end;
  B182:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(200); goto B200 end end else begin D.Step(188); goto B188 end;
  B188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := Ord(v3 > 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(200); goto B200 end end else begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 3);
    D.ResultWord(v4);
    begin D.Step(200); goto B200 end;
  B200:
    v1 := D.Argument();
    if v1=0 then begin D.Step(203); goto B203 end else begin D.Step(202); goto B202 end;
  B202:
    D.ReturnFrame();
    Exit;
  B203:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(182); goto B182 end else begin D.Step(215); goto B215 end;
  B215:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B216, B230, B233, B235, B236, B265, B268, B272, B276, B279, B280, B284, B287, B297, B304, B311, B320, B321, B325, B329, B335, B342, B345, B348, B349, B355, B362, B365, B368, B369, B373, B379, B386, B389, B392, B393, B397, B400, B403, B404, B408;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      216: goto B216;
      230: goto B230;
      233: goto B233;
      235: goto B235;
      236: goto B236;
      265: goto B265;
      268: goto B268;
      272: goto B272;
      276: goto B276;
      279: goto B279;
      280: goto B280;
      284: goto B284;
      287: goto B287;
      297: goto B297;
      304: goto B304;
      311: goto B311;
      320: goto B320;
      321: goto B321;
      325: goto B325;
      329: goto B329;
      335: goto B335;
      342: goto B342;
      345: goto B345;
      348: goto B348;
      349: goto B349;
      355: goto B355;
      362: goto B362;
      365: goto B365;
      368: goto B368;
      369: goto B369;
      373: goto B373;
      379: goto B379;
      386: goto B386;
      389: goto B389;
      392: goto B392;
      393: goto B393;
      397: goto B397;
      400: goto B400;
      403: goto B403;
      404: goto B404;
      408: goto B408;
    else D.Trap('invalid continuation') end;
  B216:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(233); goto B233 end end else begin D.Step(230); goto B230 end;
  B230:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    begin D.Step(233); goto B233 end;
  B233:
    v1 := D.Argument();
    if v1=0 then begin D.Step(236); goto B236 end else begin D.Step(235); goto B235 end;
  B235:
    D.ReturnFrame();
    Exit;
  B236:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+15)] := v2;
    v3 := D.Global(4);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+14)];
    v8 := LongInt(Int64(v5) + (v7));
    Inc(D.Words[D.Check(v3)],v8);
    v9 := D.Words[D.Global(3)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Check(Int64(v11)+17);
    D.Words[D.Global(3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v13)+18)] := 1;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := Ord((v15>=0) and (v15<=3));
    D.ResultWord(v15);
    if v16=0 then begin D.Step(404); goto B404 end else begin D.Step(265); goto B265 end;
  B265:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B268:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 272;
    D.Enter(3,D.Frame^);
    Exit;
  B272:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 276;
    D.Enter(2,D.Frame^);
    Exit;
  B276:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 279;
    D.Enter(4,D.Frame^);
    Exit;
  B279:
    D.ReturnFrame();
    Exit;
  B280:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 284;
    D.Enter(3,D.Frame^);
    Exit;
  B284:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 287;
    D.Enter(4,D.Frame^);
    Exit;
  B287:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(408); goto B408 end else begin D.Step(297); goto B297 end;
  B297:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v5) + (v3));
    D.ResultWord(v6);
    PC := 304;
    D.Enter(3,D.Frame^);
    Exit;
  B304:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.ResultWord(v6);
    PC := 311;
    D.Enter(4,D.Frame^);
    Exit;
  B311:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(297); goto B297 end else begin D.Step(320); goto B320 end;
  B320:
    D.ReturnFrame();
    Exit;
  B321:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 325;
    D.Enter(3,D.Frame^);
    Exit;
  B325:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 329;
    D.Enter(3,D.Frame^);
    Exit;
  B329:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(349); goto B349 end else begin D.Step(335); goto B335 end;
  B335:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(349); goto B349 end else begin D.Step(342); goto B342 end;
  B342:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 345;
    D.Enter(4,D.Frame^);
    Exit;
  B345:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 348;
    D.Enter(4,D.Frame^);
    Exit;
  B348:
    D.ReturnFrame();
    Exit;
  B349:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(369); goto B369 end else begin D.Step(355); goto B355 end;
  B355:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(369); goto B369 end else begin D.Step(362); goto B362 end;
  B362:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 365;
    D.Enter(4,D.Frame^);
    Exit;
  B365:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 368;
    D.Enter(4,D.Frame^);
    Exit;
  B368:
    D.ReturnFrame();
    Exit;
  B369:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 373;
    D.Enter(2,D.Frame^);
    Exit;
  B373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(393); goto B393 end else begin D.Step(379); goto B379 end;
  B379:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(393); goto B393 end else begin D.Step(386); goto B386 end;
  B386:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 389;
    D.Enter(4,D.Frame^);
    Exit;
  B389:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 392;
    D.Enter(4,D.Frame^);
    Exit;
  B392:
    D.ReturnFrame();
    Exit;
  B393:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 397;
    D.Enter(2,D.Frame^);
    Exit;
  B397:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 400;
    D.Enter(4,D.Frame^);
    Exit;
  B400:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 403;
    D.Enter(4,D.Frame^);
    Exit;
  B403:
    D.ReturnFrame();
    Exit;
  B404:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B408:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B409, B424, B436, B441, B448, B463, B466, B470, B477, B481, B486, B497, B509, B515, B519;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      409: goto B409;
      424: goto B424;
      436: goto B436;
      441: goto B441;
      448: goto B448;
      463: goto B463;
      466: goto B466;
      470: goto B470;
      477: goto B477;
      481: goto B481;
      486: goto B486;
      497: goto B497;
      509: goto B509;
      515: goto B515;
      519: goto B519;
    else D.Trap('invalid continuation') end;
  B409:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.ExternalWord(D.Target(11),4);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.ExternalWord(D.Target(12),8);
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(424); goto B424 end;
  B424:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.ExternalAddress(D.Target(11),4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.ExternalAddress(D.Target(12),8)] := v3;
    begin D.Step(436); goto B436 end;
  B436:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(515); goto B515 end else begin D.Step(441); goto B441 end;
  B441:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(466); goto B466 end else begin D.Step(448); goto B448 end;
  B448:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+12)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+14)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := Ord(v3 <> v11);
    if v12=0 then begin D.Step(466); goto B466 end else begin D.Step(463); goto B463 end;
  B463:
    D.Trap('TRAP 72');
    Exit;
  B466:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 470;
    D.Invoke(D.Target(14),4);
    Exit;
  B470:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Check(D.Frame^+8)] := v4;
    if v4=0 then begin D.Step(509); goto B509 end else begin D.Step(477); goto B477 end;
  B477:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(481); goto B481 end;
  B481:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(497); goto B497 end else begin D.Step(486); goto B486 end;
  B486:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (15));
    v3 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+17)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(481); goto B481 end;
  B497:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(4);
    v3 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (14));
    v6 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v5)],v6);
    begin D.Step(509); goto B509 end;
  B509:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(436); goto B436 end;
  B515:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(424); goto B424 end else begin D.Step(519); goto B519 end;
  B519:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B520, B538, B541, B547, B553, B559, B565, B566;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      520: goto B520;
      538: goto B538;
      541: goto B541;
      547: goto B547;
      553: goto B553;
      559: goto B559;
      565: goto B565;
      566: goto B566;
    else D.Trap('invalid continuation') end;
  B520:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+6;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) - (5));
    v6 := Ord((v5>=0) and (v5<=5));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(565); goto B565 end else begin D.Step(538); goto B538 end;
  B538:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B541:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    D.ReturnFrame();
    Exit;
  B547:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    D.ReturnFrame();
    Exit;
  B553:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    D.ReturnFrame();
    Exit;
  B559:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    D.ReturnFrame();
    Exit;
  B565:
    v1 := D.Argument();
    begin D.Step(566); goto B566 end;
  B566:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B567, B579, B584, B593, B596, B604, B615, B617, B620, B633, B645, B647, B650, B667, B668, B679, B682, B691, B694, B699, B718, B724, B737, B738, B747, B750, B755, B777, B783, B795, B809, B810, B819, B822, B827, B857, B862, B887, B890, B896, B899, B900, B909, B912, B917, B923, B931, B945, B959, B966, B997, B1010, B1024, B1028, B1037, B1042, B1049, B1054, B1056, B1072, B1105, B1106, B1115;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      567: goto B567;
      579: goto B579;
      584: goto B584;
      593: goto B593;
      596: goto B596;
      604: goto B604;
      615: goto B615;
      617: goto B617;
      620: goto B620;
      633: goto B633;
      645: goto B645;
      647: goto B647;
      650: goto B650;
      667: goto B667;
      668: goto B668;
      679: goto B679;
      682: goto B682;
      691: goto B691;
      694: goto B694;
      699: goto B699;
      718: goto B718;
      724: goto B724;
      737: goto B737;
      738: goto B738;
      747: goto B747;
      750: goto B750;
      755: goto B755;
      777: goto B777;
      783: goto B783;
      795: goto B795;
      809: goto B809;
      810: goto B810;
      819: goto B819;
      822: goto B822;
      827: goto B827;
      857: goto B857;
      862: goto B862;
      887: goto B887;
      890: goto B890;
      896: goto B896;
      899: goto B899;
      900: goto B900;
      909: goto B909;
      912: goto B912;
      917: goto B917;
      923: goto B923;
      931: goto B931;
      945: goto B945;
      959: goto B959;
      966: goto B966;
      997: goto B997;
      1010: goto B1010;
      1024: goto B1024;
      1028: goto B1028;
      1037: goto B1037;
      1042: goto B1042;
      1049: goto B1049;
      1054: goto B1054;
      1056: goto B1056;
      1072: goto B1072;
      1105: goto B1105;
      1106: goto B1106;
      1115: goto B1115;
    else D.Trap('invalid continuation') end;
  B567:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Pool()+19;
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(668); goto B668 end else begin D.Step(579); goto B579 end;
  B579:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(668); goto B668 end else begin D.Step(584); goto B584 end;
  B584:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := SarLongInt(v2,2 and 31);
    v4 := Ord(v3 < 4);
    if v4=0 then begin D.Step(596); goto B596 end else begin D.Step(593); goto B593 end;
  B593:
    D.Trap('TRAP 72');
    Exit;
  B596:
    v1 := D.ExternalWord(D.Target(12),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 604;
    D.Invoke(D.Target(6),1);
    Exit;
  B604:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.ExternalWord(D.Target(12),2);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v4);
    PC := 615;
    D.Invoke(D.Target(12),4);
    Exit;
  B615:
    v1 := D.Argument();
    if v1=0 then begin D.Step(620); goto B620 end else begin D.Step(617); goto B617 end;
  B617:
    D.Trap('TRAP 72');
    Exit;
  B620:
    v1 := D.ExternalWord(D.Target(12),6);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.ExternalWord(D.Target(12),2);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 633;
    D.Invoke(D.Target(6),2);
    Exit;
  B633:
    v1 := D.ExternalWord(D.Target(12),2);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.ExternalWord(D.Target(12),2);
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.ResultWord(v4);
    PC := 645;
    D.Invoke(D.Target(12),5);
    Exit;
  B645:
    v1 := D.Argument();
    if v1=0 then begin D.Step(650); goto B650 end else begin D.Step(647); goto B647 end;
  B647:
    D.Trap('TRAP 72');
    Exit;
  B650:
    D.Words[D.Check(D.Frame^+11)] := 12;
    v1 := D.ExternalWord(D.Target(12),3);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.ExternalWord(D.Target(12),2);
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := LongInt(Int64(v5) * (v6));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 667;
    D.Invoke(D.Target(6),2);
    Exit;
  B667:
    D.ReturnFrame();
    Exit;
  B668:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (4));
    v4 := Ord((v3>=0) and (v3<=65));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1105); goto B1105 end else begin D.Step(679); goto B679 end;
  B679:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B682:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := SarLongInt(v2,2 and 31);
    v4 := Ord(v3 <> 4);
    if v4=0 then begin D.Step(694); goto B694 end else begin D.Step(691); goto B691 end;
  B691:
    D.Trap('TRAP 72');
    Exit;
  B694:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 699;
    D.Invoke(D.Target(12),1);
    Exit;
  B699:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(12),9);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(12),10);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (2 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 718;
    D.Invoke(D.Target(6),1);
    Exit;
  B718:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1115); goto B1115 end else begin D.Step(724); goto B724 end;
  B724:
    v1 := D.ExternalWord(D.Target(12),9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(12),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.ResultWord(v6);
    PC := 737;
    D.Enter(7,D.Frame^);
    Exit;
  B737:
    D.ReturnFrame();
    Exit;
  B738:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := SarLongInt(v2,2 and 31);
    v4 := Ord(v3 <> 10);
    if v4=0 then begin D.Step(750); goto B750 end else begin D.Step(747); goto B747 end;
  B747:
    D.Trap('TRAP 72');
    Exit;
  B750:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 755;
    D.Invoke(D.Target(12),6);
    Exit;
  B755:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(12),19);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(12),20);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*10);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) + (4));
    v12 := SarLongInt(v11,2 and 31);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v12);
    PC := 777;
    D.Invoke(D.Target(6),1);
    Exit;
  B777:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1115); goto B1115 end else begin D.Step(783); goto B783 end;
  B783:
    v1 := D.ExternalWord(D.Target(12),19);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(12),20);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    D.ResultWord(v5);
    PC := 795;
    D.Enter(7,D.Frame^);
    Exit;
  B795:
    v1 := D.ExternalWord(D.Target(12),19);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(12),20);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    v6 := LongInt(Int64(v5) + (4));
    D.ResultWord(v6);
    PC := 809;
    D.Enter(7,D.Frame^);
    Exit;
  B809:
    D.ReturnFrame();
    Exit;
  B810:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := SarLongInt(v2,2 and 31);
    v4 := Ord(v3 <> 7);
    if v4=0 then begin D.Step(822); goto B822 end else begin D.Step(819); goto B819 end;
  B819:
    D.Trap('TRAP 72');
    Exit;
  B822:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 827;
    D.Invoke(D.Target(12),2);
    Exit;
  B827:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(12),13);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(12),14);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v4)+(v6))] := v9;
    v10 := D.ExternalWord(D.Target(12),11);
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.ExternalWord(D.Target(12),12);
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := D.Check(Int64(v10)+Int64(v12)*7);
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(7);
    PC := 857;
    D.Invoke(D.Target(6),1);
    Exit;
  B857:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1115); goto B1115 end else begin D.Step(862); goto B862 end;
  B862:
    v1 := D.ExternalWord(D.Target(12),11);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(12),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := Ord(v11=0);
    if v12=0 then begin D.Step(890); goto B890 end else begin D.Step(887); goto B887 end;
  B887:
    D.Trap('TRAP 72');
    Exit;
  B890:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 0);
    if v3=0 then begin D.Step(1115); goto B1115 end else begin D.Step(896); goto B896 end;
  B896:
    D.Trap('TRAP 72');
    Exit;
  B899:
    D.ReturnFrame();
    Exit;
  B900:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := SarLongInt(v2,2 and 31);
    v4 := Ord(v3 <> 3);
    if v4=0 then begin D.Step(912); goto B912 end else begin D.Step(909); goto B909 end;
  B909:
    D.Trap('TRAP 72');
    Exit;
  B912:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(997); goto B997 end else begin D.Step(917); goto B917 end;
  B917:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 923;
    D.Invoke(D.Target(6),1);
    Exit;
  B923:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.ExternalWord(D.Target(12),23);
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(966); goto B966 end else begin D.Step(931); goto B931 end;
  B931:
    v1 := D.ExternalAddress(D.Target(12),15);
    v2 := D.ExternalAddress(D.Target(12),16);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(12);
    PC := 945;
    D.Invoke(D.Target(2),10);
    Exit;
  B945:
    v1 := D.ExternalAddress(D.Target(12),17);
    v2 := D.ExternalAddress(D.Target(12),18);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 959;
    D.Invoke(D.Target(2),10);
    Exit;
  B959:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.ExternalAddress(D.Target(12),23)] := v3;
    begin D.Step(966); goto B966 end;
  B966:
    v1 := D.ExternalWord(D.Target(12),15);
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.ExternalWord(D.Target(12),16);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*3);
    v6 := D.Words[D.Global(6)];
    D.ForwardWords(v5,v6,3);
    v7 := D.ExternalWord(D.Target(12),17);
    v8 := D.Words[D.Global(6)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := D.ExternalWord(D.Target(12),18);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v7)+(v9))] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Global(6)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    D.Words[D.Check(Int64(v13)+7)] := v15;
    D.ReturnFrame();
    Exit;
  B997:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.ExternalWord(D.Target(12),23);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(1037); goto B1037 end else begin D.Step(1010); goto B1010 end;
  B1010:
    v1 := D.ExternalWord(D.Target(12),17);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.ExternalWord(D.Target(12),18);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v4 = v6);
    if v7=0 then begin D.Step(1028); goto B1028 end else begin D.Step(1024); goto B1024 end;
  B1024:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    D.ReturnFrame();
    Exit;
  B1028:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1010); goto B1010 end else begin D.Step(1037); goto B1037 end;
  B1037:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1042;
    D.Invoke(D.Target(12),3);
    Exit;
  B1042:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1056); goto B1056 end else begin D.Step(1049); goto B1049 end;
  B1049:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1054;
    D.Invoke(D.Target(12),3);
    Exit;
  B1054:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    begin D.Step(1056); goto B1056 end;
  B1056:
    v1 := D.ExternalWord(D.Target(12),15);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(12),16);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*3);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(3);
    PC := 1072;
    D.Invoke(D.Target(6),1);
    Exit;
  B1072:
    v1 := D.ExternalWord(D.Target(12),17);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(12),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v1)+(v3))] := v6;
    v7 := D.ExternalWord(D.Target(12),15);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.ExternalWord(D.Target(12),16);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Check(Int64(v7)+Int64(v9)*3);
    D.Words[D.Check(D.Frame^+13)] := v11;
    v12 := -(1);
    D.Words[D.Check(Int64(v11)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+13)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    D.Words[D.Check(Int64(v13)+2)] := v15;
    D.ReturnFrame();
    Exit;
  B1105:
    v1 := D.Argument();
    begin D.Step(1106); goto B1106 end;
  B1106:
    v1 := D.Pool()+12;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1115;
    D.Enter(1,D.Frame^);
    Exit;
  B1115:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1116, B1129, B1159, B1168, B1181, B1190, B1208, B1213, B1218, B1230, B1247, B1258, B1266, B1269, B1286, B1287, B1297, B1300, B1318, B1324, B1327, B1335, B1338, B1356, B1360, B1373, B1391, B1408, B1409, B1421;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1116: goto B1116;
      1129: goto B1129;
      1159: goto B1159;
      1168: goto B1168;
      1181: goto B1181;
      1190: goto B1190;
      1208: goto B1208;
      1213: goto B1213;
      1218: goto B1218;
      1230: goto B1230;
      1247: goto B1247;
      1258: goto B1258;
      1266: goto B1266;
      1269: goto B1269;
      1286: goto B1286;
      1287: goto B1287;
      1297: goto B1297;
      1300: goto B1300;
      1318: goto B1318;
      1324: goto B1324;
      1327: goto B1327;
      1335: goto B1335;
      1338: goto B1338;
      1356: goto B1356;
      1360: goto B1360;
      1373: goto B1373;
      1391: goto B1391;
      1408: goto B1408;
      1409: goto B1409;
      1421: goto B1421;
    else D.Trap('invalid continuation') end;
  B1116:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+93;
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1287); goto B1287 end else begin D.Step(1129); goto B1129 end;
  B1129:
    v1 := D.ExternalWord(D.Target(12),2);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.ExternalWord(D.Target(12),8);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.ExternalWord(D.Target(12),5);
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v9) * (12));
    v11 := LongInt(Int64(v7) + (v10));
    v12 := D.Check(Int64(v11)+16);
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := D.Words[D.Global(5)];
    if v13=0 then begin D.Step(1168); goto B1168 end else begin D.Step(1159); goto B1159 end;
  B1159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(12),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 15;
    D.ReturnFrame();
    Exit;
  B1168:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1181;
    D.Invoke(D.Target(2),10);
    Exit;
  B1181:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(12),2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 1190;
    D.Invoke(D.Target(6),1);
    Exit;
  B1190:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.ExternalWord(D.Target(12),6);
    v5 := D.ExternalWord(D.Target(12),2);
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v6);
    PC := 1208;
    D.Invoke(D.Target(6),2);
    Exit;
  B1208:
    v1 := D.ExternalWord(D.Target(12),2);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1213); goto B1213 end;
  B1213:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1258); goto B1258 end else begin D.Step(1218); goto B1218 end;
  B1218:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.ExternalWord(D.Target(11),2);
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(Int64(v6)+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1230;
    D.Invoke(D.Target(6),2);
    Exit;
  B1230:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.ExternalWord(D.Target(11),2);
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Check(Int64(v7)+13)];
    v9 := D.Words[D.Global(2)];
    v10 := D.Words[D.Check(Int64(v9)+14)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 1247;
    D.Invoke(D.Target(6),2);
    Exit;
  B1247:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(Int64(v4)+17)];
    D.Words[D.Global(2)] := v5;
    begin D.Step(1213); goto B1213 end;
  B1258:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(12),2);
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(1269); goto B1269 end else begin D.Step(1266); goto B1266 end;
  B1266:
    D.Trap('TRAP 72');
    Exit;
  B1269:
    D.Words[D.Check(D.Frame^+8)] := 12;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.ExternalWord(D.Target(12),3);
    v4 := D.ExternalWord(D.Target(12),2);
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v5) * (v6));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v7);
    PC := 1286;
    D.Invoke(D.Target(6),2);
    Exit;
  B1286:
    D.ReturnFrame();
    Exit;
  B1287:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (4));
    v4 := Ord((v3>=0) and (v3<=65));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1408); goto B1408 end else begin D.Step(1297); goto B1297 end;
  B1297:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1300:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(12),9);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(12),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+1)] := 15;
    D.ReturnFrame();
    Exit;
  B1318:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1327); goto B1327 end else begin D.Step(1324); goto B1324 end;
  B1324:
    D.Trap('TRAP 72');
    Exit;
  B1327:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.ExternalWord(D.Target(12),24);
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1338); goto B1338 end else begin D.Step(1335); goto B1335 end;
  B1335:
    D.Trap('TRAP 72');
    Exit;
  B1338:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(12),19);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(12),20);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+1)] := 39;
    D.ReturnFrame();
    Exit;
  B1356:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1373); goto B1373 end else begin D.Step(1360); goto B1360 end;
  B1360:
    v1 := D.ExternalWord(D.Target(12),11);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(12),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    D.Words[D.Check(Int64(v5)+5)] := 1;
    begin D.Step(1373); goto B1373 end;
  B1373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(12),11);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(12),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*7);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+1)] := 27;
    D.ReturnFrame();
    Exit;
  B1391:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(12),15);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(12),16);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*3);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+1)] := 11;
    D.ReturnFrame();
    Exit;
  B1408:
    v1 := D.Argument();
    begin D.Step(1409); goto B1409 end;
  B1409:
    v1 := D.Pool()+85;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1421;
    D.Enter(1,D.Frame^);
    Exit;
  B1421:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1424, B1447, B1458, B1463, B1474, B1479, B1484, B1522, B1527, B1532, B1535, B1540, B1543;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      1424: goto B1424;
      1447: goto B1447;
      1458: goto B1458;
      1463: goto B1463;
      1474: goto B1474;
      1479: goto B1479;
      1484: goto B1484;
      1522: goto B1522;
      1527: goto B1527;
      1532: goto B1532;
      1535: goto B1535;
      1540: goto B1540;
      1543: goto B1543;
    else D.Trap('invalid continuation') end;
  B1424:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := SarLongInt(v9,1 and 31);
    v11 := D.Words[D.Global(8)];
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := D.Check(Int64(v6)+Int64(v10)*3);
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.Words[D.Check(D.Frame^+8)] := v13;
    begin D.Step(1447); goto B1447 end;
  B1447:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(1463); goto B1463 end else begin D.Step(1458); goto B1458 end;
  B1458:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1447); goto B1447 end;
  B1463:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Global(8)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*3);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v1 < v6);
    if v7=0 then begin D.Step(1479); goto B1479 end else begin D.Step(1474); goto B1474 end;
  B1474:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1463); goto B1463 end;
  B1479:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1522); goto B1522 end else begin D.Step(1484); goto B1484 end;
  B1484:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(8)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*3);
    D.ForwardWords(v1,v5,3);
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Global(8)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Check(Int64(v6)+Int64(v7)*3);
    v10 := D.Words[D.Global(7)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Global(8)];
    if (v11<0) or (v11>v12) then D.Trap('range');
    v13 := D.Check(Int64(v10)+Int64(v11)*3);
    D.ForwardWords(v9,v13,3);
    v14 := D.Words[D.Global(7)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Global(8)];
    if (v15<0) or (v15>v16) then D.Trap('range');
    v17 := D.Check(Int64(v14)+Int64(v15)*3);
    v18 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v17,v18,3);
    v19 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v19)],1);
    v20 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v20)],1);
    begin D.Step(1522); goto B1522 end;
  B1522:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1447); goto B1447 end else begin D.Step(1527); goto B1527 end;
  B1527:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1535); goto B1535 end else begin D.Step(1532); goto B1532 end;
  B1532:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1535;
    D.Enter(9,D.Frame^);
    Exit;
  B1535:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1543); goto B1543 end else begin D.Step(1540); goto B1540 end;
  B1540:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1543;
    D.Enter(9,D.Frame^);
    Exit;
  B1543:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1544, B1561, B1576, B1615, B1624, B1637, B1652, B1691, B1700, B1713, B1761, B1768, B1771, B1777, B1778, B1785;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      1544: goto B1544;
      1561: goto B1561;
      1576: goto B1576;
      1615: goto B1615;
      1624: goto B1624;
      1637: goto B1637;
      1652: goto B1652;
      1691: goto B1691;
      1700: goto B1700;
      1713: goto B1713;
      1761: goto B1761;
      1768: goto B1768;
      1771: goto B1771;
      1777: goto B1777;
      1778: goto B1778;
      1785: goto B1785;
    else D.Trap('invalid continuation') end;
  B1544:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.ExternalWord(D.Target(12),22);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1624); goto B1624 end else begin D.Step(1561); goto B1561 end;
  B1561:
    v1 := D.ExternalWord(D.Target(12),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(12),12);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*7);
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1615); goto B1615 end else begin D.Step(1576); goto B1576 end;
  B1576:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.ExternalWord(D.Target(12),11);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.ExternalWord(D.Target(12),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v5)+Int64(v6)*7);
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v4)+0)] := v9;
    v10 := D.Words[D.Global(7)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Global(8)];
    if (v11<0) or (v11>v12) then D.Trap('range');
    v13 := D.Check(Int64(v10)+Int64(v11)*3);
    D.Words[D.Check(Int64(v13)+1)] := 4;
    v14 := D.Words[D.Global(7)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Global(8)];
    if (v15<0) or (v15>v16) then D.Trap('range');
    v17 := D.Check(Int64(v14)+Int64(v15)*3);
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := LongInt(Int64(v18) + (1));
    D.Words[D.Check(Int64(v17)+2)] := v19;
    v20 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v20)],1);
    begin D.Step(1615); goto B1615 end;
  B1615:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1561); goto B1561 end else begin D.Step(1624); goto B1624 end;
  B1624:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.ExternalWord(D.Target(12),23);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1700); goto B1700 end else begin D.Step(1637); goto B1637 end;
  B1637:
    v1 := D.ExternalWord(D.Target(12),15);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(12),16);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1691); goto B1691 end else begin D.Step(1652); goto B1652 end;
  B1652:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.ExternalWord(D.Target(12),15);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.ExternalWord(D.Target(12),16);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v5)+Int64(v6)*3);
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v4)+0)] := v9;
    v10 := D.Words[D.Global(7)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Global(8)];
    if (v11<0) or (v11>v12) then D.Trap('range');
    v13 := D.Check(Int64(v10)+Int64(v11)*3);
    D.Words[D.Check(Int64(v13)+1)] := 2;
    v14 := D.Words[D.Global(7)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Global(8)];
    if (v15<0) or (v15>v16) then D.Trap('range');
    v17 := D.Check(Int64(v14)+Int64(v15)*3);
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := LongInt(Int64(v18) + (1));
    D.Words[D.Check(Int64(v17)+2)] := v19;
    v20 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v20)],1);
    begin D.Step(1691); goto B1691 end;
  B1691:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1637); goto B1637 end else begin D.Step(1700); goto B1700 end;
  B1700:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.ExternalWord(D.Target(12),5);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1761); goto B1761 end else begin D.Step(1713); goto B1713 end;
  B1713:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.ExternalWord(D.Target(12),3);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.ExternalWord(D.Target(12),4);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v5)+Int64(v6)*3);
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v9;
    v10 := D.Words[D.Global(7)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Global(8)];
    if (v11<0) or (v11>v12) then D.Trap('range');
    v13 := D.Check(Int64(v10)+Int64(v11)*3);
    D.Words[D.Check(Int64(v13)+1)] := 4;
    v14 := D.Words[D.Global(7)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Global(8)];
    if (v15<0) or (v15>v16) then D.Trap('range');
    v17 := D.Check(Int64(v14)+Int64(v15)*3);
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := LongInt(Int64(v18) + (1));
    D.Words[D.Check(Int64(v17)+2)] := v19;
    v20 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v20)],1);
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := LongInt(Int64(v21) + (1));
    D.Words[D.Check(D.Frame^+4)] := v22;
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := Ord(v22 > v23);
    if v24=0 then begin D.Step(1713); goto B1713 end else begin D.Step(1761); goto B1761 end;
  B1761:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(1771); goto B1771 end else begin D.Step(1768); goto B1768 end;
  B1768:
    D.Trap('TRAP 72');
    Exit;
  B1771:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1778); goto B1778 end else begin D.Step(1777); goto B1777 end;
  B1777:
    D.ReturnFrame();
    Exit;
  B1778:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1785;
    D.Enter(9,D.Frame^);
    Exit;
  B1785:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1786, B1791, B1792, B1804;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1786: goto B1786;
      1791: goto B1791;
      1792: goto B1792;
      1804: goto B1804;
    else D.Trap('invalid continuation') end;
  B1786:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(1792); goto B1792 end else begin D.Step(1791); goto B1791 end;
  B1791:
    D.ReturnFrame();
    Exit;
  B1792:
    v1 := D.Pool()+159;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1804;
    D.Enter(1,D.Frame^);
    Exit;
  B1804:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1807, B1829, B1835, B1838;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1807: goto B1807;
      1829: goto B1829;
      1835: goto B1835;
      1838: goto B1838;
    else D.Trap('invalid continuation') end;
  B1807:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := v6 and (255);
    D.Words[D.Check(Int64(v2)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (6));
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := D.Check(D.Frame^+4);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(1);
    PC := 1829;
    D.Invoke(D.Target(5),31);
    Exit;
  B1829:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1838); goto B1838 end else begin D.Step(1835); goto B1835 end;
  B1835:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 1838;
    D.Enter(12,v1);
    Exit;
  B1838:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1839, B1847, B1850, B1863, B1885, B1900, B1903;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1839: goto B1839;
      1847: goto B1847;
      1850: goto B1850;
      1863: goto B1863;
      1885: goto B1885;
      1900: goto B1900;
      1903: goto B1903;
    else D.Trap('invalid continuation') end;
  B1839:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1850); goto B1850 end else begin D.Step(1847); goto B1847 end;
  B1847:
    D.Trap('TRAP 72');
    Exit;
  B1850:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(1885); goto B1885 end else begin D.Step(1863); goto B1863 end;
  B1863:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    Inc(D.Words[D.Check(v2)],v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (6));
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(1863); goto B1863 end else begin D.Step(1885); goto B1885 end;
  B1885:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := v3 and (255);
    D.Words[D.Check(Int64(v1)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1900;
    D.Invoke(D.Target(5),33);
    Exit;
  B1900:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 1903;
    D.Enter(12,v1);
    Exit;
  B1903:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1904, B1915, B1922, B1928, B1932;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1904: goto B1904;
      1915: goto B1915;
      1922: goto B1922;
      1928: goto B1928;
      1932: goto B1932;
    else D.Trap('invalid continuation') end;
  B1904:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v3)+6)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    PC := 1915;
    D.Enter(13,v5);
    Exit;
  B1915:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v3);
    PC := 1922;
    D.Invoke(D.Target(5),17);
    Exit;
  B1922:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 1928;
    D.Enter(13,v4);
    Exit;
  B1928:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 1932;
    D.Enter(13,v1);
    Exit;
  B1932:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1936, B1943, B1952, B1961, B1967, B1974, B1980;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1936: goto B1936;
      1943: goto B1943;
      1952: goto B1952;
      1961: goto B1961;
      1967: goto B1967;
      1974: goto B1974;
      1980: goto B1980;
    else D.Trap('invalid continuation') end;
  B1936:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 1943;
    D.Invoke(D.Target(5),17);
    Exit;
  B1943:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 1952;
    D.Invoke(D.Target(5),16);
    Exit;
  B1952:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 1961;
    D.Enter(13,v4);
    Exit;
  B1961:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1967;
    D.Enter(13,v3);
    Exit;
  B1967:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1974;
    D.Invoke(D.Target(5),16);
    Exit;
  B1974:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := -(v2);
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 1980;
    D.Enter(13,v4);
    Exit;
  B1980:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1981, B1989, B1994, B2001, B2006, B2010, B2015, B2023, B2028;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1981: goto B1981;
      1989: goto B1989;
      1994: goto B1994;
      2001: goto B2001;
      2006: goto B2006;
      2010: goto B2010;
      2015: goto B2015;
      2023: goto B2023;
      2028: goto B2028;
    else D.Trap('invalid continuation') end;
  B1981:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1989); goto B1989 end;
  B1989:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2006); goto B2006 end else begin D.Step(1994); goto B1994 end;
  B1994:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(2006); goto B2006 end else begin D.Step(2001); goto B2001 end;
  B2001:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1989); goto B1989 end;
  B2006:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2010;
    D.Enter(13,v2);
    Exit;
  B2010:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2028); goto B2028 end else begin D.Step(2015); goto B2015 end;
  B2015:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    PC := 2023;
    D.Enter(13,v5);
    Exit;
  B2023:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2010); goto B2010 end;
  B2028:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2029, B2038, B2043, B2050, B2055, B2060, B2067, B2072, B2080, B2085, B2093, B2098, B2103, B2105, B2110, B2118, B2123;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2029: goto B2029;
      2038: goto B2038;
      2043: goto B2043;
      2050: goto B2050;
      2055: goto B2055;
      2060: goto B2060;
      2067: goto B2067;
      2072: goto B2072;
      2080: goto B2080;
      2085: goto B2085;
      2093: goto B2093;
      2098: goto B2098;
      2103: goto B2103;
      2105: goto B2105;
      2110: goto B2110;
      2118: goto B2118;
      2123: goto B2123;
    else D.Trap('invalid continuation') end;
  B2029:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(2038); goto B2038 end;
  B2038:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2055); goto B2055 end else begin D.Step(2043); goto B2043 end;
  B2043:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(2055); goto B2055 end else begin D.Step(2050); goto B2050 end;
  B2050:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2038); goto B2038 end;
  B2055:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2072); goto B2072 end else begin D.Step(2060); goto B2060 end;
  B2060:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(2072); goto B2072 end else begin D.Step(2067); goto B2067 end;
  B2067:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2055); goto B2055 end;
  B2072:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    PC := 2080;
    D.Enter(13,v5);
    Exit;
  B2080:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2098); goto B2098 end else begin D.Step(2085); goto B2085 end;
  B2085:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    PC := 2093;
    D.Enter(13,v5);
    Exit;
  B2093:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2080); goto B2080 end;
  B2098:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(46);
    PC := 2103;
    D.Enter(13,v1);
    Exit;
  B2103:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(2105); goto B2105 end;
  B2105:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2123); goto B2123 end else begin D.Step(2110); goto B2110 end;
  B2110:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    PC := 2118;
    D.Enter(13,v5);
    Exit;
  B2118:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2105); goto B2105 end;
  B2123:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2124, B2130, B2133, B2139, B2143, B2144, B2152, B2156;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2124: goto B2124;
      2130: goto B2130;
      2133: goto B2133;
      2139: goto B2139;
      2143: goto B2143;
      2144: goto B2144;
      2152: goto B2152;
      2156: goto B2156;
    else D.Trap('invalid continuation') end;
  B2124:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(2133); goto B2133 end else begin D.Step(2130); goto B2130 end;
  B2130:
    D.Trap('TRAP 72');
    Exit;
  B2133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 128);
    if v2=0 then begin D.Step(2144); goto B2144 end else begin D.Step(2139); goto B2139 end;
  B2139:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2143;
    D.Enter(13,v2);
    Exit;
  B2143:
    D.ReturnFrame();
    Exit;
  B2144:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,8 and 31);
    v3 := D.Check(Int64(v2)+128);
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 2152;
    D.Enter(13,v4);
    Exit;
  B2152:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2156;
    D.Enter(13,v2);
    Exit;
  B2156:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B2157, B2197, B2213, B2215, B2224, B2240, B2242, B2259, B2261, B2267, B2275, B2292, B2336, B2352, B2366, B2369, B2377, B2378, B2381, B2408, B2415, B2417, B2420, B2423, B2429, B2435, B2441, B2443, B2445, B2448, B2454, B2460, B2462, B2465, B2468, B2470, B2474, B2477, B2480, B2483, B2485, B2488, B2491, B2495, B2501, B2504, B2507, B2510, B2512, B2515, B2518, B2521, B2523, B2526, B2529, B2532, B2535, B2537, B2540, B2556, B2571, B2598, B2615, B2623, B2626, B2629, B2639, B2653, B2668, B2685, B2690, B2693, B2696, B2706, B2720, B2739, B2747, B2750, B2763, B2765, B2778, B2781, B2784, B2787, B2801, B2815, B2828, B2845, B2853, B2876, B2880, B2883, B2893, B2895, B2898, B2901;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2157: goto B2157;
      2197: goto B2197;
      2213: goto B2213;
      2215: goto B2215;
      2224: goto B2224;
      2240: goto B2240;
      2242: goto B2242;
      2259: goto B2259;
      2261: goto B2261;
      2267: goto B2267;
      2275: goto B2275;
      2292: goto B2292;
      2336: goto B2336;
      2352: goto B2352;
      2366: goto B2366;
      2369: goto B2369;
      2377: goto B2377;
      2378: goto B2378;
      2381: goto B2381;
      2408: goto B2408;
      2415: goto B2415;
      2417: goto B2417;
      2420: goto B2420;
      2423: goto B2423;
      2429: goto B2429;
      2435: goto B2435;
      2441: goto B2441;
      2443: goto B2443;
      2445: goto B2445;
      2448: goto B2448;
      2454: goto B2454;
      2460: goto B2460;
      2462: goto B2462;
      2465: goto B2465;
      2468: goto B2468;
      2470: goto B2470;
      2474: goto B2474;
      2477: goto B2477;
      2480: goto B2480;
      2483: goto B2483;
      2485: goto B2485;
      2488: goto B2488;
      2491: goto B2491;
      2495: goto B2495;
      2501: goto B2501;
      2504: goto B2504;
      2507: goto B2507;
      2510: goto B2510;
      2512: goto B2512;
      2515: goto B2515;
      2518: goto B2518;
      2521: goto B2521;
      2523: goto B2523;
      2526: goto B2526;
      2529: goto B2529;
      2532: goto B2532;
      2535: goto B2535;
      2537: goto B2537;
      2540: goto B2540;
      2556: goto B2556;
      2571: goto B2571;
      2598: goto B2598;
      2615: goto B2615;
      2623: goto B2623;
      2626: goto B2626;
      2629: goto B2629;
      2639: goto B2639;
      2653: goto B2653;
      2668: goto B2668;
      2685: goto B2685;
      2690: goto B2690;
      2693: goto B2693;
      2696: goto B2696;
      2706: goto B2706;
      2720: goto B2720;
      2739: goto B2739;
      2747: goto B2747;
      2750: goto B2750;
      2763: goto B2763;
      2765: goto B2765;
      2778: goto B2778;
      2781: goto B2781;
      2784: goto B2784;
      2787: goto B2787;
      2801: goto B2801;
      2815: goto B2815;
      2828: goto B2828;
      2845: goto B2845;
      2853: goto B2853;
      2876: goto B2876;
      2880: goto B2880;
      2883: goto B2883;
      2893: goto B2893;
      2895: goto B2895;
      2898: goto B2898;
      2901: goto B2901;
    else D.Trap('invalid continuation') end;
  B2157:
    D.Reserve(18);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+192;
    D.Words[D.Check(D.Frame^+20)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+12)] := v6;
    D.Words[D.Check(D.Frame^+18)] := 2147483520;
    v7 := D.ExternalWord(D.Target(12),8);
    v8 := Ord(v7 >= 65536);
    if v8=0 then begin D.Step(2215); goto B2215 end else begin D.Step(2197); goto B2197 end;
  B2197:
    D.Store(0);
    v1 := D.Pool()+165;
    v2 := -(1);
    v3 := D.ExternalWord(D.Target(1),10);
    D.Store(v3);
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2213;
    D.IndirectCall();
    Exit;
  B2213:
    D.Release(1);
    begin D.Step(2215); goto B2215 end;
  B2215:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 >= 65536);
    if v2=0 then begin D.Step(2242); goto B2242 end else begin D.Step(2224); goto B2224 end;
  B2224:
    D.Store(0);
    v1 := D.Pool()+173;
    v2 := -(1);
    v3 := D.ExternalWord(D.Target(1),10);
    D.Store(v3);
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2240;
    D.IndirectCall();
    Exit;
  B2240:
    D.Release(1);
    begin D.Step(2242); goto B2242 end;
  B2242:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(12),17);
    v3 := D.ExternalWord(D.Target(12),18);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(0))];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(255);
    PC := 2259;
    D.IndirectCall();
    Exit;
  B2259:
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(2261); goto B2261 end;
  B2261:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 < 251);
    if v2=0 then begin D.Step(2292); goto B2292 end else begin D.Step(2267); goto B2267 end;
  B2267:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(2292); goto B2292 end else begin D.Step(2275); goto B2275 end;
  B2275:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(2261); goto B2261 end;
  B2292:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(46);
    v3 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    if (v5<0) or (v5>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(111);
    v6 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    if (v8<0) or (v8>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v7,v8)] := Byte(98);
    v9 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(D.Frame^+13)];
    if (v11<0) or (v11>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v10,v11)] := Byte(106);
    v12 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v12)],1);
    begin D.Step(2336); goto B2336 end;
  B2336:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := Ord(v4 > 255);
    if v5=0 then begin D.Step(2336); goto B2336 end else begin D.Step(2352); goto B2352 end;
  B2352:
    v1 := D.Check(D.Frame^+8);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Pool()+179;
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 2366;
    D.Invoke(D.Target(5),2);
    Exit;
  B2366:
    D.Release(1);
    PC := 2369;
    D.Enter(12,D.Frame^);
    Exit;
  B2369:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(4096);
    PC := 2377;
    D.Invoke(D.Target(5),28);
    Exit;
  B2377:
    PC := 2378;
    D.Enter(12,D.Frame^);
    Exit;
  B2378:
    D.ResultWord(128);
    PC := 2381;
    D.Enter(15,D.Frame^);
    Exit;
  B2381:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+180;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 2408;
    D.Invoke(D.Target(7),4);
    Exit;
  B2408:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 2415;
    D.Enter(17,D.Frame^);
    Exit;
  B2415:
    PC := 2417;
    D.Enter(16,D.Frame^);
    Exit;
  B2417:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2445); goto B2445 end else begin D.Step(2420); goto B2420 end;
  B2420:
    D.ResultWord(150);
    PC := 2423;
    D.Enter(15,D.Frame^);
    Exit;
  B2423:
    v1 := D.Pool()+182;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2429;
    D.Enter(17,D.Frame^);
    Exit;
  B2429:
    v1 := D.Pool()+184;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2435;
    D.Enter(17,D.Frame^);
    Exit;
  B2435:
    v1 := D.Pool()+186;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2441;
    D.Enter(17,D.Frame^);
    Exit;
  B2441:
    PC := 2443;
    D.Enter(16,D.Frame^);
    Exit;
  B2443:
    begin D.Step(2462); goto B2462 end;
  B2445:
    D.ResultWord(150);
    PC := 2448;
    D.Enter(15,D.Frame^);
    Exit;
  B2448:
    v1 := D.Pool()+188;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2454;
    D.Enter(17,D.Frame^);
    Exit;
  B2454:
    v1 := D.Pool()+190;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2460;
    D.Enter(17,D.Frame^);
    Exit;
  B2460:
    PC := 2462;
    D.Enter(16,D.Frame^);
    Exit;
  B2462:
    D.ResultWord(152);
    PC := 2465;
    D.Enter(15,D.Frame^);
    Exit;
  B2465:
    D.ResultWord(96);
    PC := 2468;
    D.Enter(13,D.Frame^);
    Exit;
  B2468:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 2470;
    D.Enter(13,D.Frame^);
    Exit;
  B2470:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.ResultWord(v2);
    PC := 2474;
    D.Enter(13,D.Frame^);
    Exit;
  B2474:
    D.ResultWord(1);
    PC := 2477;
    D.Enter(19,D.Frame^);
    Exit;
  B2477:
    D.ResultWord(1);
    PC := 2480;
    D.Enter(19,D.Frame^);
    Exit;
  B2480:
    D.ResultWord(0);
    PC := 2483;
    D.Enter(19,D.Frame^);
    Exit;
  B2483:
    PC := 2485;
    D.Enter(16,D.Frame^);
    Exit;
  B2485:
    D.ResultWord(152);
    PC := 2488;
    D.Enter(15,D.Frame^);
    Exit;
  B2488:
    D.ResultWord(96);
    PC := 2491;
    D.Enter(13,D.Frame^);
    Exit;
  B2491:
    v1 := D.ExternalWord(D.Target(12),8);
    D.ResultWord(v1);
    PC := 2495;
    D.Enter(13,D.Frame^);
    Exit;
  B2495:
    v1 := D.ExternalWord(D.Target(12),8);
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.ResultWord(v2);
    PC := 2501;
    D.Enter(13,D.Frame^);
    Exit;
  B2501:
    D.ResultWord(2);
    PC := 2504;
    D.Enter(19,D.Frame^);
    Exit;
  B2504:
    D.ResultWord(2);
    PC := 2507;
    D.Enter(19,D.Frame^);
    Exit;
  B2507:
    D.ResultWord(0);
    PC := 2510;
    D.Enter(19,D.Frame^);
    Exit;
  B2510:
    PC := 2512;
    D.Enter(16,D.Frame^);
    Exit;
  B2512:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2537); goto B2537 end else begin D.Step(2515); goto B2515 end;
  B2515:
    D.ResultWord(152);
    PC := 2518;
    D.Enter(15,D.Frame^);
    Exit;
  B2518:
    D.ResultWord(116);
    PC := 2521;
    D.Enter(13,D.Frame^);
    Exit;
  B2521:
    D.ResultWord(0);
    PC := 2523;
    D.Enter(13,D.Frame^);
    Exit;
  B2523:
    D.ResultWord(64);
    PC := 2526;
    D.Enter(13,D.Frame^);
    Exit;
  B2526:
    D.ResultWord(3);
    PC := 2529;
    D.Enter(19,D.Frame^);
    Exit;
  B2529:
    D.ResultWord(3);
    PC := 2532;
    D.Enter(19,D.Frame^);
    Exit;
  B2532:
    D.ResultWord(0);
    PC := 2535;
    D.Enter(19,D.Frame^);
    Exit;
  B2535:
    PC := 2537;
    D.Enter(16,D.Frame^);
    Exit;
  B2537:
    D.ResultWord(140);
    PC := 2540;
    D.Enter(15,D.Frame^);
    Exit;
  B2540:
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.ExternalWord(D.Target(12),22);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2639); goto B2639 end else begin D.Step(2556); goto B2556 end;
  B2556:
    v1 := D.ExternalWord(D.Target(12),11);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.ExternalWord(D.Target(12),12);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*7);
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(2629); goto B2629 end else begin D.Step(2571); goto B2571 end;
  B2571:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(12),17);
    v3 := D.ExternalWord(D.Target(12),11);
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.ExternalWord(D.Target(12),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v3)+Int64(v4)*7);
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.ExternalWord(D.Target(12),18);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v2)+(v7))];
    v10 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(255);
    PC := 2598;
    D.IndirectCall();
    Exit;
  B2598:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(12),13);
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.ExternalWord(D.Target(12),14);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(255);
    PC := 2615;
    D.IndirectCall();
    Exit;
  B2615:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 2623;
    D.Enter(18,D.Frame^);
    Exit;
  B2623:
    D.ResultWord(0);
    PC := 2626;
    D.Enter(19,D.Frame^);
    Exit;
  B2626:
    v1 := D.Check(D.Frame^+15);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2629); goto B2629 end;
  B2629:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2556); goto B2556 end else begin D.Step(2639); goto B2639 end;
  B2639:
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.ExternalWord(D.Target(12),23);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2706); goto B2706 end else begin D.Step(2653); goto B2653 end;
  B2653:
    v1 := D.ExternalWord(D.Target(12),15);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.ExternalWord(D.Target(12),16);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(2696); goto B2696 end else begin D.Step(2668); goto B2668 end;
  B2668:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(12),17);
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.ExternalWord(D.Target(12),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(255);
    PC := 2685;
    D.IndirectCall();
    Exit;
  B2685:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 2690;
    D.Enter(17,D.Frame^);
    Exit;
  B2690:
    D.ResultWord(0);
    PC := 2693;
    D.Enter(19,D.Frame^);
    Exit;
  B2693:
    v1 := D.Check(D.Frame^+15);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2696); goto B2696 end;
  B2696:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2653); goto B2653 end else begin D.Step(2706); goto B2706 end;
  B2706:
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.ExternalWord(D.Target(12),5);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2763); goto B2763 end else begin D.Step(2720); goto B2720 end;
  B2720:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(12),3);
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.ExternalWord(D.Target(12),4);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*3);
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(255);
    PC := 2739;
    D.IndirectCall();
    Exit;
  B2739:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 2747;
    D.Enter(18,D.Frame^);
    Exit;
  B2747:
    D.ResultWord(0);
    PC := 2750;
    D.Enter(19,D.Frame^);
    Exit;
  B2750:
    v1 := D.Check(D.Frame^+15);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+19)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(2720); goto B2720 end else begin D.Step(2763); goto B2763 end;
  B2763:
    PC := 2765;
    D.Enter(16,D.Frame^);
    Exit;
  B2765:
    v1 := D.Global(7);
    v2 := D.Global(8);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(12);
    PC := 2778;
    D.Invoke(D.Target(2),10);
    Exit;
  B2778:
    D.ResultWord(144);
    PC := 2781;
    D.Enter(15,D.Frame^);
    Exit;
  B2781:
    D.ResultWord(0);
    PC := 2784;
    D.Enter(19,D.Frame^);
    Exit;
  B2784:
    D.ResultWord(1);
    PC := 2787;
    D.Enter(19,D.Frame^);
    Exit;
  B2787:
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.ExternalWord(D.Target(12),22);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2893); goto B2893 end else begin D.Step(2801); goto B2801 end;
  B2801:
    v1 := D.ExternalWord(D.Target(12),11);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.ExternalWord(D.Target(12),12);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*7);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(2883); goto B2883 end else begin D.Step(2815); goto B2815 end;
  B2815:
    v1 := D.ExternalWord(D.Target(12),11);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.ExternalWord(D.Target(12),12);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*7);
    v5 := D.Words[D.Check(Int64(v4)+5)];
    if v5=0 then begin D.Step(2883); goto B2883 end else begin D.Step(2828); goto B2828 end;
  B2828:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(12),13);
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.ExternalWord(D.Target(12),14);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(255);
    PC := 2845;
    D.IndirectCall();
    Exit;
  B2845:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 2853;
    D.Enter(18,D.Frame^);
    Exit;
  B2853:
    v1 := D.ExternalWord(D.Target(14),3);
    v2 := D.ExternalWord(D.Target(12),11);
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.ExternalWord(D.Target(12),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.ExternalWord(D.Target(14),4);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v1)+(v6))];
    v9 := D.Words[D.Check(Int64(v8)+15)];
    D.Words[D.Check(D.Frame^+14)] := v9;
    D.ResultWord(v9);
    PC := 2876;
    D.Enter(13,D.Frame^);
    Exit;
  B2876:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.ResultWord(v2);
    PC := 2880;
    D.Enter(13,D.Frame^);
    Exit;
  B2880:
    D.ResultWord(0);
    PC := 2883;
    D.Enter(19,D.Frame^);
    Exit;
  B2883:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2801); goto B2801 end else begin D.Step(2893); goto B2893 end;
  B2893:
    PC := 2895;
    D.Enter(16,D.Frame^);
    Exit;
  B2895:
    D.ResultWord(144);
    PC := 2898;
    D.Enter(15,D.Frame^);
    Exit;
  B2898:
    D.ResultWord(0);
    PC := 2901;
    D.Enter(19,D.Frame^);
    Exit;
  B2901:
    D.ResultWord(2);
    PC := 2904;
    D.Enter(19,D.Frame^);
    Exit;
  end;
  procedure Routine11_1;
  label B2904, B2909, B2911, B2913, B2916, B2918, B2921, B2929, B2931, B2933, B2936, B2950, B2969, B2977, B2980, B2983, B2986, B3000, B3004, B3009, B3014, B3016, B3026, B3028, B3031, B3034, B3037, B3051, B3065, B3079, B3092, B3109, B3117, B3140, B3144, B3147, B3157, B3159, B3169, B3172, B3175, B3177, B3181, B3185, B3187, B3189, B3193, B3195, B3202, B3207, B3220, B3237, B3247, B3264, B3279, B3292, B3309, B3319, B3336, B3357, B3359, B3363, B3366, B3369, B3371, B3374, B3377, B3379, B3381, B3383, B3390, B3398, B3399, B3403, B3411, B3414, B3417, B3419, B3423, B3437, B3442, B3445, B3451, B3475, B3480, B3486, B3501, B3513, B3519, B3522, B3532, B3534, B3540, B3543, B3557, B3561;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2904: goto B2904;
      2909: goto B2909;
      2911: goto B2911;
      2913: goto B2913;
      2916: goto B2916;
      2918: goto B2918;
      2921: goto B2921;
      2929: goto B2929;
      2931: goto B2931;
      2933: goto B2933;
      2936: goto B2936;
      2950: goto B2950;
      2969: goto B2969;
      2977: goto B2977;
      2980: goto B2980;
      2983: goto B2983;
      2986: goto B2986;
      3000: goto B3000;
      3004: goto B3004;
      3009: goto B3009;
      3014: goto B3014;
      3016: goto B3016;
      3026: goto B3026;
      3028: goto B3028;
      3031: goto B3031;
      3034: goto B3034;
      3037: goto B3037;
      3051: goto B3051;
      3065: goto B3065;
      3079: goto B3079;
      3092: goto B3092;
      3109: goto B3109;
      3117: goto B3117;
      3140: goto B3140;
      3144: goto B3144;
      3147: goto B3147;
      3157: goto B3157;
      3159: goto B3159;
      3169: goto B3169;
      3172: goto B3172;
      3175: goto B3175;
      3177: goto B3177;
      3181: goto B3181;
      3185: goto B3185;
      3187: goto B3187;
      3189: goto B3189;
      3193: goto B3193;
      3195: goto B3195;
      3202: goto B3202;
      3207: goto B3207;
      3220: goto B3220;
      3237: goto B3237;
      3247: goto B3247;
      3264: goto B3264;
      3279: goto B3279;
      3292: goto B3292;
      3309: goto B3309;
      3319: goto B3319;
      3336: goto B3336;
      3357: goto B3357;
      3359: goto B3359;
      3363: goto B3363;
      3366: goto B3366;
      3369: goto B3369;
      3371: goto B3371;
      3374: goto B3374;
      3377: goto B3377;
      3379: goto B3379;
      3381: goto B3381;
      3383: goto B3383;
      3390: goto B3390;
      3398: goto B3398;
      3399: goto B3399;
      3403: goto B3403;
      3411: goto B3411;
      3414: goto B3414;
      3417: goto B3417;
      3419: goto B3419;
      3423: goto B3423;
      3437: goto B3437;
      3442: goto B3442;
      3445: goto B3445;
      3451: goto B3451;
      3475: goto B3475;
      3480: goto B3480;
      3486: goto B3486;
      3501: goto B3501;
      3513: goto B3513;
      3519: goto B3519;
      3522: goto B3522;
      3532: goto B3532;
      3534: goto B3534;
      3540: goto B3540;
      3543: goto B3543;
      3557: goto B3557;
      3561: goto B3561;
    else D.Trap('invalid continuation') end;
  B2904:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 2909;
    D.Enter(17,D.Frame^);
    Exit;
  B2909:
    D.ResultWord(0);
    PC := 2911;
    D.Enter(13,D.Frame^);
    Exit;
  B2911:
    D.ResultWord(0);
    PC := 2913;
    D.Enter(13,D.Frame^);
    Exit;
  B2913:
    D.ResultWord(0);
    PC := 2916;
    D.Enter(19,D.Frame^);
    Exit;
  B2916:
    PC := 2918;
    D.Enter(16,D.Frame^);
    Exit;
  B2918:
    D.ResultWord(136);
    PC := 2921;
    D.Enter(15,D.Frame^);
    Exit;
  B2921:
    D.Words[D.Check(D.Frame^+13)] := 49313;
    v1 := LongInt(RorDWord(Cardinal(49313),8 and 31));
    D.ResultWord(v1);
    PC := 2929;
    D.Enter(13,D.Frame^);
    Exit;
  B2929:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2931;
    D.Enter(13,D.Frame^);
    Exit;
  B2931:
    PC := 2933;
    D.Enter(16,D.Frame^);
    Exit;
  B2933:
    D.ResultWord(176);
    PC := 2936;
    D.Enter(15,D.Frame^);
    Exit;
  B2936:
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.ExternalWord(D.Target(12),5);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3026); goto B3026 end else begin D.Step(2950); goto B2950 end;
  B2950:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(12),3);
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.ExternalWord(D.Target(12),4);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*3);
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(255);
    PC := 2969;
    D.IndirectCall();
    Exit;
  B2969:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 2977;
    D.Enter(18,D.Frame^);
    Exit;
  B2977:
    D.ResultWord(0);
    PC := 2980;
    D.Enter(19,D.Frame^);
    Exit;
  B2980:
    D.ResultWord(97);
    PC := 2983;
    D.Enter(13,D.Frame^);
    Exit;
  B2983:
    D.ResultWord(136);
    PC := 2986;
    D.Enter(13,D.Frame^);
    Exit;
  B2986:
    v1 := D.ExternalWord(D.Target(12),3);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.ExternalWord(D.Target(12),4);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+14)] := v5;
    D.ResultWord(v5);
    PC := 3000;
    D.Enter(13,D.Frame^);
    Exit;
  B3000:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.ResultWord(v2);
    PC := 3004;
    D.Enter(13,D.Frame^);
    Exit;
  B3004:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(RorDWord(Cardinal(v1),16 and 31));
    D.ResultWord(v2);
    PC := 3009;
    D.Enter(13,D.Frame^);
    Exit;
  B3009:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(RorDWord(Cardinal(v1),24 and 31));
    D.ResultWord(v2);
    PC := 3014;
    D.Enter(13,D.Frame^);
    Exit;
  B3014:
    D.ResultWord(1);
    PC := 3016;
    D.Enter(13,D.Frame^);
    Exit;
  B3016:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2950); goto B2950 end else begin D.Step(3026); goto B3026 end;
  B3026:
    PC := 3028;
    D.Enter(16,D.Frame^);
    Exit;
  B3028:
    D.ResultWord(146);
    PC := 3031;
    D.Enter(15,D.Frame^);
    Exit;
  B3031:
    D.ResultWord(0);
    PC := 3034;
    D.Enter(19,D.Frame^);
    Exit;
  B3034:
    D.ResultWord(1);
    PC := 3037;
    D.Enter(19,D.Frame^);
    Exit;
  B3037:
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.ExternalWord(D.Target(12),22);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3157); goto B3157 end else begin D.Step(3051); goto B3051 end;
  B3051:
    v1 := D.ExternalWord(D.Target(12),11);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.ExternalWord(D.Target(12),12);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*7);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(3147); goto B3147 end else begin D.Step(3065); goto B3065 end;
  B3065:
    v1 := D.ExternalWord(D.Target(12),11);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.ExternalWord(D.Target(12),12);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*7);
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(3147); goto B3147 end else begin D.Step(3079); goto B3079 end;
  B3079:
    v1 := D.ExternalWord(D.Target(12),13);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.ExternalWord(D.Target(12),14);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(3147); goto B3147 end else begin D.Step(3092); goto B3092 end;
  B3092:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(12),13);
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.ExternalWord(D.Target(12),14);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(255);
    PC := 3109;
    D.IndirectCall();
    Exit;
  B3109:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 3117;
    D.Enter(18,D.Frame^);
    Exit;
  B3117:
    v1 := D.ExternalWord(D.Target(14),3);
    v2 := D.ExternalWord(D.Target(12),11);
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.ExternalWord(D.Target(12),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.ExternalWord(D.Target(14),4);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v1)+(v6))];
    v9 := D.Words[D.Check(Int64(v8)+15)];
    D.Words[D.Check(D.Frame^+14)] := v9;
    D.ResultWord(v9);
    PC := 3140;
    D.Enter(13,D.Frame^);
    Exit;
  B3140:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.ResultWord(v2);
    PC := 3144;
    D.Enter(13,D.Frame^);
    Exit;
  B3144:
    D.ResultWord(0);
    PC := 3147;
    D.Enter(19,D.Frame^);
    Exit;
  B3147:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3051); goto B3051 end else begin D.Step(3157); goto B3157 end;
  B3157:
    PC := 3159;
    D.Enter(16,D.Frame^);
    Exit;
  B3159:
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 0;
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+18)] := v1;
    begin D.Step(3169); goto B3169 end;
  B3169:
    D.ResultWord(160);
    PC := 3172;
    D.Enter(15,D.Frame^);
    Exit;
  B3172:
    D.ResultWord(1);
    PC := 3175;
    D.Enter(19,D.Frame^);
    Exit;
  B3175:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3177;
    D.Enter(13,D.Frame^);
    Exit;
  B3177:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.ResultWord(v2);
    PC := 3181;
    D.Enter(13,D.Frame^);
    Exit;
  B3181:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3193); goto B3193 end else begin D.Step(3185); goto B3185 end;
  B3185:
    D.ResultWord(0);
    PC := 3187;
    D.Enter(13,D.Frame^);
    Exit;
  B3187:
    D.ResultWord(0);
    PC := 3189;
    D.Enter(13,D.Frame^);
    Exit;
  B3189:
    D.Words[D.Check(D.Frame^+14)] := 2;
    begin D.Step(3195); goto B3195 end;
  B3193:
    D.Words[D.Check(D.Frame^+14)] := 0;
    begin D.Step(3195); goto B3195 end;
  B3195:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 = 2147483520);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3357); goto B3357 end else begin D.Step(3202); goto B3202 end;
  B3202:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3279); goto B3279 end else begin D.Step(3207); goto B3207 end;
  B3207:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v6 > 1024);
    if v7=0 then begin D.Step(3247); goto B3247 end else begin D.Step(3220); goto B3220 end;
  B3220:
    v1 := D.ExternalWord(D.Target(11),2);
    v2 := D.ExternalWord(D.Target(11),3);
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := LongInt(Int64(1024) - (v7));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3237;
    D.Enter(14,D.Frame^);
    Exit;
  B3237:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(1024) - (v2));
    Inc(D.Words[D.Check(v1)],v3);
    begin D.Step(3357); goto B3357 end;
  B3247:
    v1 := D.ExternalWord(D.Target(11),2);
    v2 := D.ExternalWord(D.Target(11),3);
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := D.Words[D.Check(Int64(v7)+12)];
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := LongInt(Int64(v8) - (v9));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 3264;
    D.Enter(14,D.Frame^);
    Exit;
  B3264:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v3) - (v4));
    Inc(D.Words[D.Check(v1)],v5);
    D.Words[D.Check(D.Frame^+16)] := 1;
    D.Words[D.Check(D.Frame^+15)] := 0;
    begin D.Step(3195); goto B3195 end;
  B3279:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v6 > 1024);
    if v7=0 then begin D.Step(3319); goto B3319 end else begin D.Step(3292); goto B3292 end;
  B3292:
    v1 := D.ExternalWord(D.Target(11),2);
    v2 := D.ExternalWord(D.Target(11),3);
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := LongInt(Int64(1024) - (v7));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3309;
    D.Enter(14,D.Frame^);
    Exit;
  B3309:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(1024) - (v2));
    Inc(D.Words[D.Check(v1)],v3);
    begin D.Step(3357); goto B3357 end;
  B3319:
    v1 := D.ExternalWord(D.Target(11),2);
    v2 := D.ExternalWord(D.Target(11),3);
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := D.Words[D.Check(Int64(v7)+14)];
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := LongInt(Int64(v8) - (v9));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 3336;
    D.Enter(14,D.Frame^);
    Exit;
  B3336:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v3) - (v4));
    Inc(D.Words[D.Check(v1)],v5);
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := D.Words[D.Check(Int64(v6)+17)];
    D.Words[D.Check(D.Frame^+18)] := v7;
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 0;
    begin D.Step(3195); goto B3195 end;
  B3357:
    PC := 3359;
    D.Enter(16,D.Frame^);
    Exit;
  B3359:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3383); goto B3383 end else begin D.Step(3363); goto B3363 end;
  B3363:
    D.ResultWord(156);
    PC := 3366;
    D.Enter(15,D.Frame^);
    Exit;
  B3366:
    D.ResultWord(200);
    PC := 3369;
    D.Enter(13,D.Frame^);
    Exit;
  B3369:
    D.ResultWord(0);
    PC := 3371;
    D.Enter(13,D.Frame^);
    Exit;
  B3371:
    D.ResultWord(80);
    PC := 3374;
    D.Enter(13,D.Frame^);
    Exit;
  B3374:
    D.ResultWord(2);
    PC := 3377;
    D.Enter(19,D.Frame^);
    Exit;
  B3377:
    D.ResultWord(0);
    PC := 3379;
    D.Enter(13,D.Frame^);
    Exit;
  B3379:
    D.ResultWord(0);
    PC := 3381;
    D.Enter(13,D.Frame^);
    Exit;
  B3381:
    PC := 3383;
    D.Enter(16,D.Frame^);
    Exit;
  B3383:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 = 2147483520);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3398); goto B3398 end else begin D.Step(3390); goto B3390 end;
  B3390:
    v1 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v1)],1024);
    begin D.Step(3169); goto B3169 end;
  B3398:
    PC := 3399;
    D.Enter(10,D.Frame^);
    Exit;
  B3399:
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 0;
    begin D.Step(3403); goto B3403 end;
  B3403:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.ExternalWord(D.Target(12),8);
    v3 := Ord(v1 >= v2);
    v4 := Ord(v3=0);
    if v4=0 then begin PC := 3660; Exit end else begin D.Step(3411); goto B3411 end;
  B3411:
    D.ResultWord(160);
    PC := 3414;
    D.Enter(15,D.Frame^);
    Exit;
  B3414:
    D.ResultWord(2);
    PC := 3417;
    D.Enter(19,D.Frame^);
    Exit;
  B3417:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3419;
    D.Enter(13,D.Frame^);
    Exit;
  B3419:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.ResultWord(v2);
    PC := 3423;
    D.Enter(13,D.Frame^);
    Exit;
  B3423:
    v1 := D.ExternalWord(D.Target(12),8);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := Ord(v3 > 1024);
    if v4=0 then begin D.Step(3442); goto B3442 end else begin D.Step(3437); goto B3437 end;
  B3437:
    D.Words[D.Check(D.Frame^+16)] := 1024;
    begin D.Step(3442); goto B3442 end;
  B3442:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    begin D.Step(3445); goto B3445 end;
  B3445:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3480); goto B3480 end else begin D.Step(3451); goto B3451 end;
  B3451:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := D.Words[D.Global(8)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Check(Int64(v6)+Int64(v7)*3);
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v5) + (v10));
    v12 := D.Words[D.Check(D.Frame^+13)];
    v13 := D.Words[D.Check(D.Frame^+16)];
    v14 := LongInt(Int64(v12) + (v13));
    v15 := Ord(v11 <= v14);
    if v15=0 then begin D.Step(3480); goto B3480 end else begin D.Step(3475); goto B3475 end;
  B3475:
    v1 := D.Check(D.Frame^+17);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3445); goto B3445 end;
  B3480:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3513); goto B3513 end else begin D.Step(3486); goto B3486 end;
  B3486:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := Ord(v5 < v8);
    if v9=0 then begin D.Step(3513); goto B3513 end else begin D.Step(3501); goto B3501 end;
  B3501:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+16)] := v7;
    begin D.Step(3513); goto B3513 end;
  B3513:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(3522); goto B3522 end else begin D.Step(3519); goto B3519 end;
  B3519:
    D.Trap('TRAP 72');
    Exit;
  B3522:
    v1 := D.ExternalWord(D.Target(12),6);
    v2 := D.ExternalWord(D.Target(12),7);
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3532;
    D.Enter(14,D.Frame^);
    Exit;
  B3532:
    PC := 3534;
    D.Enter(16,D.Frame^);
    Exit;
  B3534:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin PC := 3652; Exit end else begin D.Step(3540); goto B3540 end;
  B3540:
    D.ResultWord(156);
    PC := 3543;
    D.Enter(15,D.Frame^);
    Exit;
  B3543:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) - (2));
    v7 := Ord((v6>=0) and (v6<=2));
    D.ResultWord(v6);
    if v7=0 then begin PC := 3637; Exit end else begin D.Step(3557); goto B3557 end;
  B3557:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3561:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(52224) + (v5));
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := LongInt(RorDWord(Cardinal(v8),8 and 31));
    D.ResultWord(v9);
    PC := 3579;
    D.Enter(13,D.Frame^);
    Exit;
  end;
  procedure Routine11_2;
  label B3579, B3581, B3584, B3593, B3595, B3597, B3599, B3617, B3619, B3622, B3631, B3633, B3635, B3637, B3638, B3641, B3650, B3652, B3660, B3669, B3672, B3678, B3681, B3687, B3699, B3716, B3720, B3725, B3730, B3740, B3748, B3750, B3753, B3756, B3759, B3761, B3764, B3767, B3769, B3771, B3773, B3775, B3777, B3782, B3783;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3579: goto B3579;
      3581: goto B3581;
      3584: goto B3584;
      3593: goto B3593;
      3595: goto B3595;
      3597: goto B3597;
      3599: goto B3599;
      3617: goto B3617;
      3619: goto B3619;
      3622: goto B3622;
      3631: goto B3631;
      3633: goto B3633;
      3635: goto B3635;
      3637: goto B3637;
      3638: goto B3638;
      3641: goto B3641;
      3650: goto B3650;
      3652: goto B3652;
      3660: goto B3660;
      3669: goto B3669;
      3672: goto B3672;
      3678: goto B3678;
      3681: goto B3681;
      3687: goto B3687;
      3699: goto B3699;
      3716: goto B3716;
      3720: goto B3720;
      3725: goto B3725;
      3730: goto B3730;
      3740: goto B3740;
      3748: goto B3748;
      3750: goto B3750;
      3753: goto B3753;
      3756: goto B3756;
      3759: goto B3759;
      3761: goto B3761;
      3764: goto B3764;
      3767: goto B3767;
      3769: goto B3769;
      3771: goto B3771;
      3773: goto B3773;
      3775: goto B3775;
      3777: goto B3777;
      3782: goto B3782;
      3783: goto B3783;
    else D.Trap('invalid continuation') end;
  B3579:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3581;
    D.Enter(13,D.Frame^);
    Exit;
  B3581:
    D.ResultWord(82);
    PC := 3584;
    D.Enter(13,D.Frame^);
    Exit;
  B3584:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v5);
    PC := 3593;
    D.Enter(19,D.Frame^);
    Exit;
  B3593:
    D.ResultWord(0);
    PC := 3595;
    D.Enter(13,D.Frame^);
    Exit;
  B3595:
    D.ResultWord(0);
    PC := 3597;
    D.Enter(13,D.Frame^);
    Exit;
  B3597:
    begin D.Step(3641); goto B3641 end;
  B3599:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(51200) + (v5));
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := LongInt(RorDWord(Cardinal(v8),8 and 31));
    D.ResultWord(v9);
    PC := 3617;
    D.Enter(13,D.Frame^);
    Exit;
  B3617:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3619;
    D.Enter(13,D.Frame^);
    Exit;
  B3619:
    D.ResultWord(82);
    PC := 3622;
    D.Enter(13,D.Frame^);
    Exit;
  B3622:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v5);
    PC := 3631;
    D.Enter(19,D.Frame^);
    Exit;
  B3631:
    D.ResultWord(0);
    PC := 3633;
    D.Enter(13,D.Frame^);
    Exit;
  B3633:
    D.ResultWord(0);
    PC := 3635;
    D.Enter(13,D.Frame^);
    Exit;
  B3635:
    begin D.Step(3641); goto B3641 end;
  B3637:
    v1 := D.Argument();
    begin D.Step(3638); goto B3638 end;
  B3638:
    D.Trap('TRAP 69');
    Exit;
  B3641:
    v1 := D.Check(D.Frame^+15);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin PC := 3543; Exit end else begin D.Step(3650); goto B3650 end;
  B3650:
    PC := 3652;
    D.Enter(16,D.Frame^);
    Exit;
  B3652:
    v1 := D.Check(D.Frame^+13);
    v2 := D.Words[D.Check(D.Frame^+16)];
    Inc(D.Words[D.Check(v1)],v2);
    begin PC := 3403; Exit end;
  B3660:
    v1 := D.Global(7);
    v2 := D.Global(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(12);
    PC := 3669;
    D.Invoke(D.Target(2),10);
    Exit;
  B3669:
    D.ResultWord(148);
    PC := 3672;
    D.Enter(15,D.Frame^);
    Exit;
  B3672:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+18)] := v1;
    D.ResultWord(0);
    PC := 3678;
    D.Enter(19,D.Frame^);
    Exit;
  B3678:
    D.ResultWord(1);
    PC := 3681;
    D.Enter(19,D.Frame^);
    Exit;
  B3681:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3748); goto B3748 end else begin D.Step(3687); goto B3687 end;
  B3687:
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+21)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3740); goto B3740 end else begin D.Step(3699); goto B3699 end;
  B3699:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := D.Words[D.Check(Int64(v7)+15)];
    v9 := LongInt(RolDWord(Cardinal(v8),16 and 31));
    v10 := LongInt(Int64(v6) + (v9));
    D.Words[D.Check(D.Frame^+15)] := v10;
    D.ResultWord(v10);
    PC := 3716;
    D.Enter(13,D.Frame^);
    Exit;
  B3716:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.ResultWord(v2);
    PC := 3720;
    D.Enter(13,D.Frame^);
    Exit;
  B3720:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(RorDWord(Cardinal(v1),16 and 31));
    D.ResultWord(v2);
    PC := 3725;
    D.Enter(13,D.Frame^);
    Exit;
  B3725:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(RorDWord(Cardinal(v1),24 and 31));
    D.ResultWord(v2);
    PC := 3730;
    D.Enter(13,D.Frame^);
    Exit;
  B3730:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3699); goto B3699 end else begin D.Step(3740); goto B3740 end;
  B3740:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    D.Words[D.Check(D.Frame^+18)] := v2;
    begin D.Step(3681); goto B3681 end;
  B3748:
    PC := 3750;
    D.Enter(16,D.Frame^);
    Exit;
  B3750:
    D.ResultWord(138);
    PC := 3753;
    D.Enter(15,D.Frame^);
    Exit;
  B3753:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3773); goto B3773 end else begin D.Step(3756); goto B3756 end;
  B3756:
    D.ResultWord(193);
    PC := 3759;
    D.Enter(13,D.Frame^);
    Exit;
  B3759:
    D.ResultWord(0);
    PC := 3761;
    D.Enter(13,D.Frame^);
    Exit;
  B3761:
    D.ResultWord(1);
    PC := 3764;
    D.Enter(19,D.Frame^);
    Exit;
  B3764:
    D.ResultWord(1);
    PC := 3767;
    D.Enter(19,D.Frame^);
    Exit;
  B3767:
    D.ResultWord(2);
    PC := 3769;
    D.Enter(13,D.Frame^);
    Exit;
  B3769:
    D.ResultWord(0);
    PC := 3771;
    D.Enter(13,D.Frame^);
    Exit;
  B3771:
    begin D.Step(3775); goto B3775 end;
  B3773:
    D.ResultWord(0);
    PC := 3775;
    D.Enter(13,D.Frame^);
    Exit;
  B3775:
    PC := 3777;
    D.Enter(16,D.Frame^);
    Exit;
  B3777:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 3782;
    D.Invoke(D.Target(5),3);
    Exit;
  B3782:
    PC := 3783;
    D.Enter(12,D.Frame^);
    Exit;
  B3783:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B3784, B3796, B3802, B3805, B3808, B3814, B3820, B3824, B3828, B3841, B3882, B3897, B3905, B3911, B3925, B3927, B3938, B3943, B3949, B3955, B3984, B3994;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40: LongInt;
  begin
    case PC of
      3784: goto B3784;
      3796: goto B3796;
      3802: goto B3802;
      3805: goto B3805;
      3808: goto B3808;
      3814: goto B3814;
      3820: goto B3820;
      3824: goto B3824;
      3828: goto B3828;
      3841: goto B3841;
      3882: goto B3882;
      3897: goto B3897;
      3905: goto B3905;
      3911: goto B3911;
      3925: goto B3925;
      3927: goto B3927;
      3938: goto B3938;
      3943: goto B3943;
      3949: goto B3949;
      3955: goto B3955;
      3984: goto B3984;
      3994: goto B3994;
    else D.Trap('invalid continuation') end;
  B3784:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.ResultWord(0); begin D.Step(3802); goto B3802 end end else begin D.Step(3796); goto B3796 end;
  B3796:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 69);
    D.ResultWord(v4);
    begin D.Step(3802); goto B3802 end;
  B3802:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3808); goto B3808 end else begin D.Step(3805); goto B3805 end;
  B3805:
    D.Trap('TRAP 72');
    Exit;
  B3808:
    v1 := D.ExternalWord(D.Target(12),23);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3824); goto B3824 end else begin D.Step(3814); goto B3814 end;
  B3814:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.SaveValues();
    PC := 3820;
    D.Invoke(D.Target(12),3);
    Exit;
  B3820:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    begin D.Step(3828); goto B3828 end;
  B3824:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+7)] := 0;
    begin D.Step(3828); goto B3828 end;
  B3828:
    v1 := D.ExternalWord(D.Target(12),17);
    v2 := D.ExternalWord(D.Target(12),18);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(3882); goto B3882 end else begin D.Step(3841); goto B3841 end;
  B3841:
    v1 := D.ExternalWord(D.Target(12),17);
    v2 := D.ExternalWord(D.Target(12),18);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v1)+(0))] := v5;
    v6 := D.ExternalWord(D.Target(12),15);
    v7 := D.ExternalWord(D.Target(12),16);
    if (0<0) or (0>v7) then D.Trap('range');
    v8 := D.Check(Int64(v6)+Int64(0)*3);
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.ExternalWord(D.Target(12),2);
    D.Words[D.Check(Int64(v10)+0)] := 1;
    v11 := D.ExternalWord(D.Target(12),2);
    D.Words[D.Check(Int64(v11)+3)] := 0;
    v12 := D.ExternalWord(D.Target(12),2);
    D.Words[D.Check(Int64(v12)+1)] := 0;
    begin D.Step(3905); goto B3905 end;
  B3882:
    v1 := D.ExternalWord(D.Target(12),17);
    v2 := D.ExternalWord(D.Target(12),18);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v3 <> v6);
    if v7=0 then begin D.Step(3905); goto B3905 end else begin D.Step(3897); goto B3897 end;
  B3897:
    v1 := D.Pool()+195;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3905;
    D.Enter(1,D.Frame^);
    Exit;
  B3905:
    v1 := D.ExternalWord(D.Target(12),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3949); goto B3949 end else begin D.Step(3911); goto B3911 end;
  B3911:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.ExternalWord(D.Target(12),6);
    v6 := D.ExternalWord(D.Target(12),7);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3925;
    D.IndirectCall();
    Exit;
  B3925:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(3927); goto B3927 end;
  B3927:
    v1 := D.ExternalWord(D.Target(12),6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.ExternalWord(D.Target(12),7);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(3943); goto B3943 end else begin D.Step(3938); goto B3938 end;
  B3938:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3927); goto B3927 end;
  B3943:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.ExternalAddress(D.Target(12),8)] := v2;
    begin D.Step(3949); goto B3949 end;
  B3949:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 3955;
    D.Invoke(D.Target(2),8);
    Exit;
  B3955:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 70;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+6)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+3)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+1)] := 0;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v11) + (5));
    D.ResultWord(v12);
    D.ResultWord(9);
    PC := 3984;
    D.Invoke(D.Target(2),8);
    Exit;
  B3984:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(Int64(v2)+2)] := 4;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 3994;
    D.Invoke(D.Target(12),2);
    Exit;
  B3994:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v7)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    D.Words[D.Check(Int64(v12)+5)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    D.Words[D.Check(Int64(v14)+6)] := 2147483520;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+5)];
    D.Words[D.Check(Int64(v16)+4)] := 2147483520;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+5)];
    D.Words[D.Check(Int64(v18)+3)] := 2147483520;
    v19 := D.ExternalWord(D.Target(12),11);
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(Int64(v20)+5)];
    v22 := D.Words[D.Check(Int64(v21)+7)];
    v23 := D.ExternalWord(D.Target(12),12);
    if (v22<0) or (v22>v23) then D.Trap('range');
    v24 := D.Check(Int64(v19)+Int64(v22)*7);
    D.Words[D.Check(Int64(v24)+5)] := 1;
    v25 := D.ExternalWord(D.Target(12),11);
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := D.Words[D.Check(Int64(v26)+5)];
    v28 := D.Words[D.Check(Int64(v27)+7)];
    v29 := D.ExternalWord(D.Target(12),12);
    if (v28<0) or (v28>v29) then D.Trap('range');
    v30 := D.Check(Int64(v25)+Int64(v28)*7);
    D.Words[D.Check(Int64(v30)+0)] := 0;
    v31 := D.ExternalWord(D.Target(12),13);
    v32 := D.Words[D.Check(D.Frame^+6)];
    v33 := D.Words[D.Check(Int64(v32)+5)];
    v34 := D.Words[D.Check(Int64(v33)+7)];
    v35 := D.ExternalWord(D.Target(12),14);
    if (v34<0) or (v34>v35) then D.Trap('range');
    v36 := D.Words[D.Check(D.Frame^+5)];
    v37 := D.Words[D.Check(Int64(v36)+0)];
    v38 := D.Words[D.Check(Int64(v37)+0)];
    D.Words[D.Check(Int64(v31)+(v34))] := v38;
    v39 := D.Words[D.Check(D.Frame^+5)];
    v40 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v39)+0)] := v40;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B4068, B4078, B4082, B4100, B4111, B4130, B4139, B4155, B4168, B4179, B4181, B4191, B4200, B4202, B4209;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4068: goto B4068;
      4078: goto B4078;
      4082: goto B4082;
      4100: goto B4100;
      4111: goto B4111;
      4130: goto B4130;
      4139: goto B4139;
      4155: goto B4155;
      4168: goto B4168;
      4179: goto B4179;
      4181: goto B4181;
      4191: goto B4191;
      4200: goto B4200;
      4202: goto B4202;
      4209: goto B4209;
    else D.Trap('invalid continuation') end;
  B4068:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Global(5)] := 1;
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4078;
    D.Enter(20,D.Frame^);
    Exit;
  B4078:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4082;
    D.Invoke(D.Target(13),1);
    Exit;
  B4082:
    v1 := D.ExternalAddress(D.Target(14),3);
    v2 := D.ExternalAddress(D.Target(14),4);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.ExternalWord(D.Target(12),2);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 4100;
    D.Invoke(D.Target(2),10);
    Exit;
  B4100:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.ExternalWord(D.Target(14),4);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4130); goto B4130 end else begin D.Step(4111); goto B4111 end;
  B4111:
    v1 := D.ExternalWord(D.Target(14),3);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.ExternalWord(D.Target(14),4);
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(4111); goto B4111 end else begin D.Step(4130); goto B4130 end;
  B4130:
    D.Words[D.Global(4)] := 2;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 4139;
    D.Invoke(D.Target(15),1);
    Exit;
  B4139:
    D.Words[D.Global(2)] := 2147483520;
    v1 := D.Global(2);
    D.Words[D.Global(3)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v2 := D.ExternalWord(D.Target(14),4);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4200); goto B4200 end else begin D.Step(4155); goto B4155 end;
  B4155:
    v1 := D.ExternalWord(D.Target(14),3);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.ExternalWord(D.Target(14),4);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(4181); goto B4181 end else begin D.Step(4168); goto B4168 end;
  B4168:
    v1 := D.Pool()+199;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4179;
    D.Enter(1,D.Frame^);
    Exit;
  B4179:
    D.Release(1);
    begin D.Step(4181); goto B4181 end;
  B4181:
    v1 := D.ExternalWord(D.Target(14),3);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.ExternalWord(D.Target(14),4);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v4);
    PC := 4191;
    D.Enter(4,D.Frame^);
    Exit;
  B4191:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4155); goto B4155 end else begin D.Step(4200); goto B4200 end;
  B4200:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 4202;
    D.Enter(5,D.Frame^);
    Exit;
  B4202:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    PC := 4209;
    D.Enter(11,D.Frame^);
    Exit;
  B4209:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B4210, B4221, B4225;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4210: goto B4210;
      4221: goto B4221;
      4225: goto B4225;
    else D.Trap('invalid continuation') end;
  B4210:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(5)] := 0;
    v3 := D.Check(D.Frame^+5);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4221;
    D.Enter(20,D.Frame^);
    Exit;
  B4221:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4225;
    D.Invoke(D.Target(13),1);
    Exit;
  B4225:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B4226, B4247, B4268, B4284, B4303, B4318, B4339, B4359, B4378, B4399, B4402;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4226: goto B4226;
      4247: goto B4247;
      4268: goto B4268;
      4284: goto B4284;
      4303: goto B4303;
      4318: goto B4318;
      4339: goto B4339;
      4359: goto B4359;
      4378: goto B4378;
      4399: goto B4399;
      4402: goto B4402;
    else D.Trap('invalid continuation') end;
  B4226:
    D.Words[D.ExternalAddress(D.Target(12),21)] := 0;
    v1 := D.ExternalAddress(D.Target(12),9);
    v2 := D.ExternalAddress(D.Target(12),10);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(20);
    D.ResultWord(16);
    PC := 4247;
    D.Invoke(D.Target(2),10);
    Exit;
  B4247:
    D.Words[D.ExternalAddress(D.Target(12),22)] := 0;
    v1 := D.ExternalAddress(D.Target(12),11);
    v2 := D.ExternalAddress(D.Target(12),12);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(20);
    D.ResultWord(28);
    PC := 4268;
    D.Invoke(D.Target(2),10);
    Exit;
  B4268:
    v1 := D.ExternalAddress(D.Target(12),13);
    v2 := D.ExternalAddress(D.Target(12),14);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(20);
    D.ResultWord(4);
    PC := 4284;
    D.Invoke(D.Target(2),10);
    Exit;
  B4284:
    D.Words[D.ExternalAddress(D.Target(12),23)] := 0;
    v1 := D.ExternalAddress(D.Target(12),15);
    v2 := D.ExternalAddress(D.Target(12),16);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(12);
    PC := 4303;
    D.Invoke(D.Target(2),10);
    Exit;
  B4303:
    v1 := D.ExternalAddress(D.Target(12),17);
    v2 := D.ExternalAddress(D.Target(12),18);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(4);
    PC := 4318;
    D.Invoke(D.Target(2),10);
    Exit;
  B4318:
    D.Words[D.ExternalAddress(D.Target(12),24)] := 0;
    v1 := D.ExternalAddress(D.Target(12),19);
    v2 := D.ExternalAddress(D.Target(12),20);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(20);
    D.ResultWord(40);
    PC := 4339;
    D.Invoke(D.Target(2),10);
    Exit;
  B4339:
    D.Words[D.ExternalAddress(D.Target(12),8)] := 0;
    v1 := D.ExternalAddress(D.Target(12),6);
    v2 := D.ExternalAddress(D.Target(12),7);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(100);
    D.ResultWord(1);
    PC := 4359;
    D.Invoke(D.Target(2),10);
    Exit;
  B4359:
    D.Words[D.ExternalAddress(D.Target(12),5)] := 0;
    v1 := D.ExternalAddress(D.Target(12),3);
    v2 := D.ExternalAddress(D.Target(12),4);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(12);
    PC := 4378;
    D.Invoke(D.Target(2),10);
    Exit;
  B4378:
    D.Words[D.ExternalAddress(D.Target(11),4)] := 0;
    v1 := D.ExternalAddress(D.Target(11),2);
    v2 := D.ExternalAddress(D.Target(11),3);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1000);
    D.ResultWord(1);
    PC := 4399;
    D.Invoke(D.Target(2),10);
    Exit;
  B4399:
    PC := 4402;
    D.Invoke(D.Target(8),2);
    Exit;
  B4402:
    v1 := D.Token(0,21);
    D.Words[D.ExternalAddress(D.Target(1),4)] := v1;
    v2 := D.Token(0,22);
    D.Words[D.ExternalAddress(D.Target(1),3)] := v2;
    v3 := D.Token(0,8);
    D.Words[D.ExternalAddress(D.Target(1),5)] := v3;
    v4 := D.Token(0,6);
    D.Words[D.ExternalAddress(D.Target(1),6)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4427;
  var v1, v2: LongInt;
  begin
    case PC of
      4427: goto B4427;
    else D.Trap('invalid continuation') end;
  B4427:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(8)] := v1;
    v2 := D.Token(0,23);
    D.Words[D.ExternalAddress(D.Target(1),2)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    96..113: Routine1;
    116..176: Routine2;
    177..215: Routine3;
    216..408: Routine4;
    409..519: Routine5;
    520..566: Routine7;
    567..1115: Routine6;
    1116..1421: Routine8;
    1424..1543: Routine9;
    1544..1785: Routine10;
    1786..1804: Routine12;
    1807..1838: Routine13;
    1839..1903: Routine14;
    1904..1932: Routine15;
    1936..1980: Routine16;
    1981..2028: Routine17;
    2029..2123: Routine18;
    2124..2156: Routine19;
    2157..2901: Routine11;
    2904..3561: Routine11_1;
    3579..3783: Routine11_2;
    3784..3994: Routine20;
    4068..4209: Routine21;
    4210..4225: Routine22;
    4226..4402: Routine23;
    4427..4427: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
