unit ExAot588_inGen;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86/inGen.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init588(var Image: TCodeModule);
procedure Run588(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init588(var Image: TCodeModule);
  const DataBytes: array[0..783] of Byte = (
    105,110,71,101,110,0,0,0,239,0,0,0,247,0,0,0,32,1,0,0,239,0,0,0,243,1,0,0,255,1,0,0,
    12,2,0,0,249,1,0,0,12,2,0,0,5,2,0,0,105,109,112,111,114,116,32,111,98,106,101,99,116,44,32,105,
    108,108,101,103,97,108,32,109,111,100,101,0,32,3,0,0,94,4,0,0,160,2,0,0,160,2,0,0,216,2,0,0,
    94,4,0,0,94,4,0,0,216,2,0,0,216,2,0,0,94,4,0,0,94,4,0,0,216,2,0,0,216,2,0,0,
    94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,216,2,0,0,94,4,0,0,94,4,0,0,94,4,0,0,
    94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,
    94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,
    94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,
    94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,
    94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,
    94,4,0,0,94,4,0,0,94,4,0,0,94,4,0,0,112,3,0,0,101,120,112,111,114,116,32,111,98,106,101,99,
    116,44,32,105,108,108,101,103,97,108,32,109,111,100,101,32,37,100,0,0,112,5,0,0,167,5,0,0,56,5,0,0,
    56,5,0,0,74,5,0,0,167,5,0,0,167,5,0,0,74,5,0,0,74,5,0,0,167,5,0,0,167,5,0,0,
    74,5,0,0,74,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,74,5,0,0,167,5,0,0,
    167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,
    167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,
    167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,
    167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,
    167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,
    167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,149,5,0,0,73,47,79,32,
    101,114,114,111,114,44,32,37,115,0,0,0,104,119,0,0,105,108,108,101,103,97,108,32,110,97,109,101,0,0,0,0,
    112,114,111,99,101,100,117,114,101,32,37,100,32,105,115,32,110,111,116,32,100,101,99,108,97,114,101,100,92,110,0,0,
    75,10,0,0,64,0,0,0,89,0,0,0,148,0,0,0,187,0,0,0,116,1,0,0,13,2,0,0,222,1,0,0,
    104,4,0,0,182,5,0,0,58,6,0,0,37,6,0,0,17,8,0,0,243,8,0,0,125,9,0,0,144,9,0,0,
    7,0,0,0,3,0,0,0,2,0,0,0,16,0,0,0);

  begin with Image do begin
    Name := 'inGen'; Path := Name+'.pas';
    Pool := 176; Procs := 16; Code := Procs;
    Multi := 2; Extra := 19;
    Globals := 24; SetLength(Imports,15);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 590;
    Imports[1].Target := 587;
    Imports[2].Target := 582;
    Imports[3].Target := 591;
    Imports[4].Target := 232;
    Imports[5].Target := 862;
    Imports[6].Target := 589;
    Imports[7].Target := 584;
    Imports[8].Target := 35;
    Imports[9].Target := 7;
    Imports[10].Target := 36;
    Imports[11].Target := 234;
    Imports[12].Target := 231;
    Imports[13].Target := 226;
    Imports[14].Target := 227;
  end end;

procedure Run588(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B64, B81, B88;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      64: goto B64;
      81: goto B81;
      88: goto B88;
    else D.Trap('invalid continuation') end;
  B64:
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
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 81;
    D.IndirectCall();
    Exit;
  B81:
    D.Release(1);
    D.ResultWord(80);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B88:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B89, B100, B106, B110, B113, B115, B120, B128, B147;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      89: goto B89;
      100: goto B100;
      106: goto B106;
      110: goto B110;
      113: goto B113;
      115: goto B115;
      120: goto B120;
      128: goto B128;
      147: goto B147;
    else D.Trap('invalid continuation') end;
  B89:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(147); goto B147 end else begin D.Step(100); goto B100 end;
  B100:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    if v3=0 then begin D.Step(147); goto B147 end else begin D.Step(106); goto B106 end;
  B106:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.ResultWord(v3);
    D.ResultWord(8);
    begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := Ord(v2 <= v1);
    if v3=0 then begin D.Step(147); goto B147 end else begin D.Step(113); goto B113 end;
  B113:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    begin D.Step(115); goto B115 end;
  B115:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := Ord(v2 < 2);
    if v3=0 then begin D.Step(147); goto B147 end else begin D.Step(120); goto B120 end;
  B120:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (14));
    Inc(D.Words[D.Check(v3)],1);
    PC := 128;
    D.Invoke(D.Target(14),1);
    Exit;
  B128:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ForwardWords(v1,v3,17);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v7)+16)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v9)+15)] := 2147483520;
    begin D.Step(147); goto B147 end;
  B147:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B148, B153, B159, B166, B171, B173, B174, B186;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      148: goto B148;
      153: goto B153;
      159: goto B159;
      166: goto B166;
      171: goto B171;
      173: goto B173;
      174: goto B174;
      186: goto B186;
    else D.Trap('invalid continuation') end;
  B148:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 10;
    begin D.Step(153); goto B153 end;
  B153:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(171); goto B171 end end else begin D.Step(159); goto B159 end;
  B159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v3 > 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(171); goto B171 end end else begin D.Step(166); goto B166 end;
  B166:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 3);
    D.ResultWord(v4);
    begin D.Step(171); goto B171 end;
  B171:
    v1 := D.Argument();
    if v1=0 then begin D.Step(174); goto B174 end else begin D.Step(173); goto B173 end;
  B173:
    D.ReturnFrame();
    Exit;
  B174:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(153); goto B153 end else begin D.Step(186); goto B186 end;
  B186:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B187, B201, B204, B206, B207, B236, B239, B241, B243, B246, B247, B251, B254, B264, B271, B278, B287, B288, B292, B294, B300, B307, B310, B313, B314, B320, B327, B330, B333, B334, B338, B344, B351, B354, B357, B358, B360, B363, B366, B367, B371;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      187: goto B187;
      201: goto B201;
      204: goto B204;
      206: goto B206;
      207: goto B207;
      236: goto B236;
      239: goto B239;
      241: goto B241;
      243: goto B243;
      246: goto B246;
      247: goto B247;
      251: goto B251;
      254: goto B254;
      264: goto B264;
      271: goto B271;
      278: goto B278;
      287: goto B287;
      288: goto B288;
      292: goto B292;
      294: goto B294;
      300: goto B300;
      307: goto B307;
      310: goto B310;
      313: goto B313;
      314: goto B314;
      320: goto B320;
      327: goto B327;
      330: goto B330;
      333: goto B333;
      334: goto B334;
      338: goto B338;
      344: goto B344;
      351: goto B351;
      354: goto B354;
      357: goto B357;
      358: goto B358;
      360: goto B360;
      363: goto B363;
      366: goto B366;
      367: goto B367;
      371: goto B371;
    else D.Trap('invalid continuation') end;
  B187:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(204); goto B204 end end else begin D.Step(201); goto B201 end;
  B201:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    D.ResultWord(v2);
    begin D.Step(204); goto B204 end;
  B204:
    v1 := D.Argument();
    if v1=0 then begin D.Step(207); goto B207 end else begin D.Step(206); goto B206 end;
  B206:
    D.ReturnFrame();
    Exit;
  B207:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+13)] := v2;
    v3 := D.Global(5);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+12)];
    v8 := LongInt(Int64(v5) + (v7));
    Inc(D.Words[D.Check(v3)],v8);
    v9 := D.Words[D.Global(4)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (15));
    D.Words[D.Global(4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v13)+16)] := 1;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := Ord((v15>=0) and (v15<=3));
    D.ResultWord(v15);
    if v16=0 then begin D.Step(367); goto B367 end else begin D.Step(236); goto B236 end;
  B236:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B239:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 241;
    D.Enter(3,D.Frame^);
    Exit;
  B241:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 243;
    D.Enter(2,D.Frame^);
    Exit;
  B243:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 246;
    D.Enter(4,D.Frame^);
    Exit;
  B246:
    D.ReturnFrame();
    Exit;
  B247:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 251;
    D.Enter(3,D.Frame^);
    Exit;
  B251:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 254;
    D.Enter(4,D.Frame^);
    Exit;
  B254:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(371); goto B371 end else begin D.Step(264); goto B264 end;
  B264:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v5) + (v3));
    D.ResultWord(v6);
    PC := 271;
    D.Enter(3,D.Frame^);
    Exit;
  B271:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.ResultWord(v6);
    PC := 278;
    D.Enter(4,D.Frame^);
    Exit;
  B278:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(264); goto B264 end else begin D.Step(287); goto B287 end;
  B287:
    D.ReturnFrame();
    Exit;
  B288:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 292;
    D.Enter(3,D.Frame^);
    Exit;
  B292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 294;
    D.Enter(3,D.Frame^);
    Exit;
  B294:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(314); goto B314 end else begin D.Step(300); goto B300 end;
  B300:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(314); goto B314 end else begin D.Step(307); goto B307 end;
  B307:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 310;
    D.Enter(4,D.Frame^);
    Exit;
  B310:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 313;
    D.Enter(4,D.Frame^);
    Exit;
  B313:
    D.ReturnFrame();
    Exit;
  B314:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(334); goto B334 end else begin D.Step(320); goto B320 end;
  B320:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(334); goto B334 end else begin D.Step(327); goto B327 end;
  B327:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 330;
    D.Enter(4,D.Frame^);
    Exit;
  B330:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 333;
    D.Enter(4,D.Frame^);
    Exit;
  B333:
    D.ReturnFrame();
    Exit;
  B334:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 338;
    D.Enter(2,D.Frame^);
    Exit;
  B338:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(358); goto B358 end else begin D.Step(344); goto B344 end;
  B344:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(358); goto B358 end else begin D.Step(351); goto B351 end;
  B351:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 354;
    D.Enter(4,D.Frame^);
    Exit;
  B354:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 357;
    D.Enter(4,D.Frame^);
    Exit;
  B357:
    D.ReturnFrame();
    Exit;
  B358:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 360;
    D.Enter(2,D.Frame^);
    Exit;
  B360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 363;
    D.Enter(4,D.Frame^);
    Exit;
  B363:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 366;
    D.Enter(4,D.Frame^);
    Exit;
  B366:
    D.ReturnFrame();
    Exit;
  B367:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B371:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B372, B387, B399, B404, B410, B424, B427, B431, B438, B441, B446, B456, B468, B473, B477;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      372: goto B372;
      387: goto B387;
      399: goto B399;
      404: goto B404;
      410: goto B410;
      424: goto B424;
      427: goto B427;
      431: goto B431;
      438: goto B438;
      441: goto B441;
      446: goto B446;
      456: goto B456;
      468: goto B468;
      473: goto B473;
      477: goto B477;
    else D.Trap('invalid continuation') end;
  B372:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.ExternalWord(D.Target(11),4);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.ExternalWord(D.Target(12),8);
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(387); goto B387 end;
  B387:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.ExternalAddress(D.Target(11),4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.ExternalAddress(D.Target(12),8)] := v3;
    begin D.Step(399); goto B399 end;
  B399:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(473); goto B473 end else begin D.Step(404); goto B404 end;
  B404:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(427); goto B427 end else begin D.Step(410); goto B410 end;
  B410:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+10)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+12)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := Ord(v3 <> v11);
    if v12=0 then begin D.Step(427); goto B427 end else begin D.Step(424); goto B424 end;
  B424:
    D.Trap('TRAP 72');
    Exit;
  B427:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 431;
    D.Invoke(D.Target(14),4);
    Exit;
  B431:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Check(D.Frame^+8)] := v4;
    if v4=0 then begin D.Step(468); goto B468 end else begin D.Step(438); goto B438 end;
  B438:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(441); goto B441 end;
  B441:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(456); goto B456 end else begin D.Step(446); goto B446 end;
  B446:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(441); goto B441 end;
  B456:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(5);
    v3 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (12));
    v6 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v5)],v6);
    begin D.Step(468); goto B468 end;
  B468:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(399); goto B399 end;
  B473:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(387); goto B387 end else begin D.Step(477); goto B477 end;
  B477:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B478, B496, B499, B505, B511, B517, B523, B524;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      478: goto B478;
      496: goto B496;
      499: goto B499;
      505: goto B505;
      511: goto B511;
      517: goto B517;
      523: goto B523;
      524: goto B524;
    else D.Trap('invalid continuation') end;
  B478:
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
    if v6=0 then begin D.Step(523); goto B523 end else begin D.Step(496); goto B496 end;
  B496:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B499:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    D.ReturnFrame();
    Exit;
  B505:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    D.ReturnFrame();
    Exit;
  B511:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    D.ReturnFrame();
    Exit;
  B517:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    D.ReturnFrame();
    Exit;
  B523:
    v1 := D.Argument();
    begin D.Step(524); goto B524 end;
  B524:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B525, B537, B542, B551, B554, B562, B573, B575, B578, B591, B603, B605, B608, B621, B635, B637, B640, B657, B658, B669, B672, B681, B684, B689, B708, B714, B727, B728, B737, B740, B745, B767, B773, B785, B799, B800, B809, B812, B817, B836, B842, B867, B870, B876, B879, B880, B889, B892, B897, B903, B911, B925, B939, B946, B977, B990, B1004, B1008, B1017, B1022, B1029, B1034, B1036, B1052, B1082, B1117, B1118, B1127;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      525: goto B525;
      537: goto B537;
      542: goto B542;
      551: goto B551;
      554: goto B554;
      562: goto B562;
      573: goto B573;
      575: goto B575;
      578: goto B578;
      591: goto B591;
      603: goto B603;
      605: goto B605;
      608: goto B608;
      621: goto B621;
      635: goto B635;
      637: goto B637;
      640: goto B640;
      657: goto B657;
      658: goto B658;
      669: goto B669;
      672: goto B672;
      681: goto B681;
      684: goto B684;
      689: goto B689;
      708: goto B708;
      714: goto B714;
      727: goto B727;
      728: goto B728;
      737: goto B737;
      740: goto B740;
      745: goto B745;
      767: goto B767;
      773: goto B773;
      785: goto B785;
      799: goto B799;
      800: goto B800;
      809: goto B809;
      812: goto B812;
      817: goto B817;
      836: goto B836;
      842: goto B842;
      867: goto B867;
      870: goto B870;
      876: goto B876;
      879: goto B879;
      880: goto B880;
      889: goto B889;
      892: goto B892;
      897: goto B897;
      903: goto B903;
      911: goto B911;
      925: goto B925;
      939: goto B939;
      946: goto B946;
      977: goto B977;
      990: goto B990;
      1004: goto B1004;
      1008: goto B1008;
      1017: goto B1017;
      1022: goto B1022;
      1029: goto B1029;
      1034: goto B1034;
      1036: goto B1036;
      1052: goto B1052;
      1082: goto B1082;
      1117: goto B1117;
      1118: goto B1118;
      1127: goto B1127;
    else D.Trap('invalid continuation') end;
  B525:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Pool()+19;
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(658); goto B658 end else begin D.Step(537); goto B537 end;
  B537:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(658); goto B658 end else begin D.Step(542); goto B542 end;
  B542:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := SarLongInt(v2,2 and 31);
    v4 := Ord(v3 < 4);
    if v4=0 then begin D.Step(554); goto B554 end else begin D.Step(551); goto B551 end;
  B551:
    D.Trap('TRAP 72');
    Exit;
  B554:
    v1 := D.ExternalWord(D.Target(12),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 562;
    D.Invoke(D.Target(7),1);
    Exit;
  B562:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.ExternalWord(D.Target(12),2);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v4);
    PC := 573;
    D.Invoke(D.Target(12),4);
    Exit;
  B573:
    v1 := D.Argument();
    if v1=0 then begin D.Step(578); goto B578 end else begin D.Step(575); goto B575 end;
  B575:
    D.Trap('TRAP 72');
    Exit;
  B578:
    v1 := D.ExternalWord(D.Target(12),6);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.ExternalWord(D.Target(12),2);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 591;
    D.Invoke(D.Target(7),2);
    Exit;
  B591:
    v1 := D.ExternalWord(D.Target(12),2);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.ExternalWord(D.Target(12),2);
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v4);
    PC := 603;
    D.Invoke(D.Target(11),3);
    Exit;
  B603:
    v1 := D.Argument();
    if v1=0 then begin D.Step(608); goto B608 end else begin D.Step(605); goto B605 end;
  B605:
    D.Trap('TRAP 72');
    Exit;
  B608:
    v1 := D.ExternalWord(D.Target(11),2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.ExternalWord(D.Target(12),2);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 621;
    D.Invoke(D.Target(7),2);
    Exit;
  B621:
    v1 := D.Check(D.Frame^+10);
    v2 := D.ExternalWord(D.Target(12),2);
    v3 := D.Words[D.Check(Int64(v2)+2)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.ExternalWord(D.Target(12),2);
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.ResultWord(v5);
    PC := 635;
    D.Invoke(D.Target(12),5);
    Exit;
  B635:
    v1 := D.Argument();
    if v1=0 then begin D.Step(640); goto B640 end else begin D.Step(637); goto B637 end;
  B637:
    D.Trap('TRAP 72');
    Exit;
  B640:
    D.Words[D.Check(D.Frame^+11)] := 8;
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
    PC := 657;
    D.Invoke(D.Target(7),2);
    Exit;
  B657:
    D.ReturnFrame();
    Exit;
  B658:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (4));
    v4 := Ord((v3>=0) and (v3<=65));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1117); goto B1117 end else begin D.Step(669); goto B669 end;
  B669:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B672:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := SarLongInt(v2,2 and 31);
    v4 := Ord(v3 <> 4);
    if v4=0 then begin D.Step(684); goto B684 end else begin D.Step(681); goto B681 end;
  B681:
    D.Trap('TRAP 72');
    Exit;
  B684:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 689;
    D.Invoke(D.Target(12),1);
    Exit;
  B689:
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
    PC := 708;
    D.Invoke(D.Target(7),1);
    Exit;
  B708:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1127); goto B1127 end else begin D.Step(714); goto B714 end;
  B714:
    v1 := D.ExternalWord(D.Target(12),9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(12),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.ResultWord(v6);
    PC := 727;
    D.Enter(7,D.Frame^);
    Exit;
  B727:
    D.ReturnFrame();
    Exit;
  B728:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := SarLongInt(v2,2 and 31);
    v4 := Ord(v3 <> 10);
    if v4=0 then begin D.Step(740); goto B740 end else begin D.Step(737); goto B737 end;
  B737:
    D.Trap('TRAP 72');
    Exit;
  B740:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 745;
    D.Invoke(D.Target(12),6);
    Exit;
  B745:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(12),17);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(12),18);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*10);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) + (4));
    v12 := SarLongInt(v11,2 and 31);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v12);
    PC := 767;
    D.Invoke(D.Target(7),1);
    Exit;
  B767:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1127); goto B1127 end else begin D.Step(773); goto B773 end;
  B773:
    v1 := D.ExternalWord(D.Target(12),17);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(12),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    D.ResultWord(v5);
    PC := 785;
    D.Enter(7,D.Frame^);
    Exit;
  B785:
    v1 := D.ExternalWord(D.Target(12),17);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(12),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    v6 := LongInt(Int64(v5) + (4));
    D.ResultWord(v6);
    PC := 799;
    D.Enter(7,D.Frame^);
    Exit;
  B799:
    D.ReturnFrame();
    Exit;
  B800:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := SarLongInt(v2,2 and 31);
    v4 := Ord(v3 <> 8);
    if v4=0 then begin D.Step(812); goto B812 end else begin D.Step(809); goto B809 end;
  B809:
    D.Trap('TRAP 72');
    Exit;
  B812:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 817;
    D.Invoke(D.Target(12),2);
    Exit;
  B817:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(12),11);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(12),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (3 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(8);
    PC := 836;
    D.Invoke(D.Target(7),1);
    Exit;
  B836:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1127); goto B1127 end else begin D.Step(842); goto B842 end;
  B842:
    v1 := D.ExternalWord(D.Target(12),11);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(12),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v9)+7)] := 0;
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := Ord(v11=0);
    if v12=0 then begin D.Step(870); goto B870 end else begin D.Step(867); goto B867 end;
  B867:
    D.Trap('TRAP 72');
    Exit;
  B870:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 0);
    if v3=0 then begin D.Step(1127); goto B1127 end else begin D.Step(876); goto B876 end;
  B876:
    D.Trap('TRAP 72');
    Exit;
  B879:
    D.ReturnFrame();
    Exit;
  B880:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := SarLongInt(v2,2 and 31);
    v4 := Ord(v3 <> 3);
    if v4=0 then begin D.Step(892); goto B892 end else begin D.Step(889); goto B889 end;
  B889:
    D.Trap('TRAP 72');
    Exit;
  B892:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(977); goto B977 end else begin D.Step(897); goto B897 end;
  B897:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 903;
    D.Invoke(D.Target(7),1);
    Exit;
  B903:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.ExternalWord(D.Target(12),21);
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(946); goto B946 end else begin D.Step(911); goto B911 end;
  B911:
    v1 := D.ExternalAddress(D.Target(12),13);
    v2 := D.ExternalAddress(D.Target(12),14);
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(12);
    PC := 925;
    D.Invoke(D.Target(2),10);
    Exit;
  B925:
    v1 := D.ExternalAddress(D.Target(12),15);
    v2 := D.ExternalAddress(D.Target(12),16);
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 939;
    D.Invoke(D.Target(2),10);
    Exit;
  B939:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.ExternalAddress(D.Target(12),21)] := v3;
    begin D.Step(946); goto B946 end;
  B946:
    v1 := D.ExternalWord(D.Target(12),13);
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.ExternalWord(D.Target(12),14);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*3);
    v6 := D.Words[D.Global(7)];
    D.ForwardWords(v5,v6,3);
    v7 := D.ExternalWord(D.Target(12),15);
    v8 := D.Words[D.Global(7)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := D.ExternalWord(D.Target(12),16);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v7)+(v9))] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Global(7)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    D.Words[D.Check(Int64(v13)+7)] := v15;
    D.ReturnFrame();
    Exit;
  B977:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.ExternalWord(D.Target(12),21);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(1017); goto B1017 end else begin D.Step(990); goto B990 end;
  B990:
    v1 := D.ExternalWord(D.Target(12),15);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.ExternalWord(D.Target(12),16);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v4 = v6);
    if v7=0 then begin D.Step(1008); goto B1008 end else begin D.Step(1004); goto B1004 end;
  B1004:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    D.ReturnFrame();
    Exit;
  B1008:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(990); goto B990 end else begin D.Step(1017); goto B1017 end;
  B1017:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1022;
    D.Invoke(D.Target(12),3);
    Exit;
  B1022:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1036); goto B1036 end else begin D.Step(1029); goto B1029 end;
  B1029:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1034;
    D.Invoke(D.Target(12),3);
    Exit;
  B1034:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    begin D.Step(1036); goto B1036 end;
  B1036:
    v1 := D.ExternalWord(D.Target(12),13);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(12),14);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*3);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(3);
    PC := 1052;
    D.Invoke(D.Target(7),1);
    Exit;
  B1052:
    v1 := D.ExternalWord(D.Target(12),15);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(12),16);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v1)+(v3))] := v6;
    v7 := D.ExternalWord(D.Target(12),13);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.ExternalWord(D.Target(12),14);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Check(Int64(v7)+Int64(v9)*3);
    D.Words[D.Check(D.Frame^+13)] := v11;
    D.ResultWord(v11);
    D.SaveValues();
    D.ResultWord(2);
    PC := 1082;
    D.Invoke(D.Target(12),4);
    Exit;
  B1082:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(Int64(v4)+2)] := v6;
    v7 := D.ExternalWord(D.Target(12),6);
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.ExternalWord(D.Target(12),7);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    D.Bytes[D.ByteIndex(v7,v9)] := Byte(v12);
    v13 := D.ExternalWord(D.Target(12),6);
    v14 := D.Words[D.Check(D.Frame^+13)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v15) + (1));
    v17 := D.ExternalWord(D.Target(12),7);
    if (v16<0) or (v16>v17) then D.Trap('range');
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(Int64(v18)+7)];
    v20 := LongInt(RorDWord(Cardinal(v19),8 and 31));
    D.Bytes[D.ByteIndex(v13,v16)] := Byte(v20);
    D.ReturnFrame();
    Exit;
  B1117:
    v1 := D.Argument();
    begin D.Step(1118); goto B1118 end;
  B1118:
    v1 := D.Pool()+12;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1127;
    D.Enter(1,D.Frame^);
    Exit;
  B1127:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1128, B1141, B1177, B1186, B1199, B1208, B1226, B1241, B1245, B1250, B1262, B1279, B1289, B1302, B1305, B1322, B1323, B1333, B1336, B1354, B1360, B1363, B1371, B1374, B1392, B1396, B1410, B1429, B1446, B1447, B1459;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1128: goto B1128;
      1141: goto B1141;
      1177: goto B1177;
      1186: goto B1186;
      1199: goto B1199;
      1208: goto B1208;
      1226: goto B1226;
      1241: goto B1241;
      1245: goto B1245;
      1250: goto B1250;
      1262: goto B1262;
      1279: goto B1279;
      1289: goto B1289;
      1302: goto B1302;
      1305: goto B1305;
      1322: goto B1322;
      1323: goto B1323;
      1333: goto B1333;
      1336: goto B1336;
      1354: goto B1354;
      1360: goto B1360;
      1363: goto B1363;
      1371: goto B1371;
      1374: goto B1374;
      1392: goto B1392;
      1396: goto B1396;
      1410: goto B1410;
      1429: goto B1429;
      1446: goto B1446;
      1447: goto B1447;
      1459: goto B1459;
    else D.Trap('invalid continuation') end;
  B1128:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+93;
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1323); goto B1323 end else begin D.Step(1141); goto B1141 end;
  B1141:
    v1 := D.ExternalWord(D.Target(12),2);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.ExternalWord(D.Target(12),8);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.ExternalWord(D.Target(12),5);
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := LongInt(Cardinal(v15) shl (3 and 31));
    v17 := LongInt(Int64(v13) + (v16));
    v18 := D.Check(Int64(v17)+16);
    D.Words[D.Check(D.Frame^+8)] := v18;
    v19 := D.Words[D.Global(6)];
    if v19=0 then begin D.Step(1186); goto B1186 end else begin D.Step(1177); goto B1177 end;
  B1177:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(12),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 15;
    D.ReturnFrame();
    Exit;
  B1186:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1199;
    D.Invoke(D.Target(2),10);
    Exit;
  B1199:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(12),2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 1208;
    D.Invoke(D.Target(7),1);
    Exit;
  B1208:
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
    PC := 1226;
    D.Invoke(D.Target(7),2);
    Exit;
  B1226:
    v1 := D.ExternalWord(D.Target(12),2);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.ExternalWord(D.Target(11),2);
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v6);
    PC := 1241;
    D.Invoke(D.Target(7),2);
    Exit;
  B1241:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(1245); goto B1245 end;
  B1245:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1289); goto B1289 end else begin D.Step(1250); goto B1250 end;
  B1250:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.ExternalWord(D.Target(11),2);
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(Int64(v6)+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1262;
    D.Invoke(D.Target(7),2);
    Exit;
  B1262:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.ExternalWord(D.Target(11),2);
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    v9 := D.Words[D.Global(3)];
    v10 := D.Words[D.Check(Int64(v9)+12)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 1279;
    D.Invoke(D.Target(7),2);
    Exit;
  B1279:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    D.Words[D.Global(3)] := v5;
    begin D.Step(1245); goto B1245 end;
  B1289:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.ExternalWord(D.Target(12),2);
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.ExternalWord(D.Target(12),2);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 <> v6);
    if v7=0 then begin D.Step(1305); goto B1305 end else begin D.Step(1302); goto B1302 end;
  B1302:
    D.Trap('TRAP 72');
    Exit;
  B1305:
    D.Words[D.Check(D.Frame^+8)] := 8;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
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
    PC := 1322;
    D.Invoke(D.Target(7),2);
    Exit;
  B1322:
    D.ReturnFrame();
    Exit;
  B1323:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (4));
    v4 := Ord((v3>=0) and (v3<=65));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1446); goto B1446 end else begin D.Step(1333); goto B1333 end;
  B1333:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1336:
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
  B1354:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1363); goto B1363 end else begin D.Step(1360); goto B1360 end;
  B1360:
    D.Trap('TRAP 72');
    Exit;
  B1363:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.ExternalWord(D.Target(12),22);
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1374); goto B1374 end else begin D.Step(1371); goto B1371 end;
  B1371:
    D.Trap('TRAP 72');
    Exit;
  B1374:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(12),17);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(12),18);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+1)] := 39;
    D.ReturnFrame();
    Exit;
  B1392:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1410); goto B1410 end else begin D.Step(1396); goto B1396 end;
  B1396:
    v1 := D.ExternalWord(D.Target(12),11);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(12),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(Int64(v6)+5)] := 1;
    begin D.Step(1410); goto B1410 end;
  B1410:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(12),11);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(12),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (3 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+1)] := 31;
    D.ReturnFrame();
    Exit;
  B1429:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(12),13);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(12),14);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*3);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+1)] := 11;
    D.ReturnFrame();
    Exit;
  B1446:
    v1 := D.Argument();
    begin D.Step(1447); goto B1447 end;
  B1447:
    v1 := D.Pool()+85;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1459;
    D.Enter(1,D.Frame^);
    Exit;
  B1459:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1462, B1523, B1537, B1541, B1550;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      1462: goto B1462;
      1523: goto B1523;
      1537: goto B1537;
      1541: goto B1541;
      1550: goto B1550;
    else D.Trap('invalid continuation') end;
  B1462:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v4)+0)] := 259;
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+2)] := v8;
    v9 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v9)+3)] := 0;
    v10 := D.Words[D.Global(2)];
    v11 := D.ExternalWord(D.Target(12),8);
    D.Words[D.Check(Int64(v10)+4)] := v11;
    v12 := D.Words[D.Global(2)];
    v13 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v12)+5)] := v13;
    v14 := D.Words[D.Global(2)];
    v15 := D.ExternalWord(D.Target(12),5);
    D.Words[D.Check(Int64(v14)+6)] := v15;
    v16 := D.Words[D.Global(2)];
    v17 := D.ExternalWord(D.Target(12),21);
    v18 := LongInt(Int64(v17) - (1));
    D.Words[D.Check(Int64(v16)+7)] := v18;
    v19 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v19)+8)] := 0;
    v20 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v20)+9)] := 0;
    v21 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v21)+10)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v22 := D.ExternalWord(D.Target(12),20);
    v23 := LongInt(Int64(v22) - (1));
    D.Words[D.Check(D.Frame^+8)] := v23;
    v24 := Ord(v23 >= 0);
    if v24=0 then begin D.Step(1550); goto B1550 end else begin D.Step(1523); goto B1523 end;
  B1523:
    v1 := D.ExternalWord(D.Target(12),11);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.ExternalWord(D.Target(12),12);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (3 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+7)];
    if v6=0 then begin D.Step(1541); goto B1541 end else begin D.Step(1537); goto B1537 end;
  B1537:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (10));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(1541); goto B1541 end;
  B1541:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1523); goto B1523 end else begin D.Step(1550); goto B1550 end;
  B1550:
    v1 := D.Words[D.Global(2)];
    v2 := D.ExternalWord(D.Target(12),2);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+11)] := v3;
    v4 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v4)+12)] := 0;
    v5 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v5)+13)] := 0;
    v6 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v6)+14)] := 0;
    v7 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v7)+15)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Global(2)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1573, B1578, B1579, B1591;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1573: goto B1573;
      1578: goto B1578;
      1579: goto B1579;
      1591: goto B1591;
    else D.Trap('invalid continuation') end;
  B1573:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(1579); goto B1579 end else begin D.Step(1578); goto B1578 end;
  B1578:
    D.ReturnFrame();
    Exit;
  B1579:
    v1 := D.Pool()+159;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(5),10);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1591;
    D.Enter(1,D.Frame^);
    Exit;
  B1591:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1594, B1623, B1625, B1631, B1639, B1644, B1688, B1704, B1725, B1728, B1736, B1737, B1744, B1745, B1754, B1755, B1766, B1767, B1772, B1778, B1781, B1787, B1790, B1801, B1802, B1813, B1814, B1819, B1830, B1831, B1841, B1844, B1853, B1854, B1866, B1882, B1883, B1892, B1905, B1919, B1937, B1938, B1947, B1960, B1975, B1976, B1993, B1994, B2011, B2013, B2019, B2027, B2032, B2048, B2049, B2058, B2063, B2064;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1594: goto B1594;
      1623: goto B1623;
      1625: goto B1625;
      1631: goto B1631;
      1639: goto B1639;
      1644: goto B1644;
      1688: goto B1688;
      1704: goto B1704;
      1725: goto B1725;
      1728: goto B1728;
      1736: goto B1736;
      1737: goto B1737;
      1744: goto B1744;
      1745: goto B1745;
      1754: goto B1754;
      1755: goto B1755;
      1766: goto B1766;
      1767: goto B1767;
      1772: goto B1772;
      1778: goto B1778;
      1781: goto B1781;
      1787: goto B1787;
      1790: goto B1790;
      1801: goto B1801;
      1802: goto B1802;
      1813: goto B1813;
      1814: goto B1814;
      1819: goto B1819;
      1830: goto B1830;
      1831: goto B1831;
      1841: goto B1841;
      1844: goto B1844;
      1853: goto B1853;
      1854: goto B1854;
      1866: goto B1866;
      1882: goto B1882;
      1883: goto B1883;
      1892: goto B1892;
      1905: goto B1905;
      1919: goto B1919;
      1937: goto B1937;
      1938: goto B1938;
      1947: goto B1947;
      1960: goto B1960;
      1975: goto B1975;
      1976: goto B1976;
      1993: goto B1993;
      1994: goto B1994;
      2011: goto B2011;
      2013: goto B2013;
      2019: goto B2019;
      2027: goto B2027;
      2032: goto B2032;
      2048: goto B2048;
      2049: goto B2049;
      2058: goto B2058;
      2063: goto B2063;
      2064: goto B2064;
    else D.Trap('invalid continuation') end;
  B1594:
    D.Reserve(6);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.ExternalWord(D.Target(1),8);
    D.Store(v3);
    v4 := D.ExternalWord(D.Target(12),15);
    v5 := D.ExternalWord(D.Target(12),16);
    if (0<0) or (0>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(0))];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(255);
    PC := 1623;
    D.IndirectCall();
    Exit;
  B1623:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1625); goto B1625 end;
  B1625:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 251);
    if v2=0 then begin D.Step(1644); goto B1644 end else begin D.Step(1631); goto B1631 end;
  B1631:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1644); goto B1644 end else begin D.Step(1639); goto B1639 end;
  B1639:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1625); goto B1625 end;
  B1644:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(46);
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(111);
    v6 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    if (v8<0) or (v8>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v7,v8)] := Byte(98);
    v9 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    if (v11<0) or (v11>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v10,v11)] := Byte(106);
    v12 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v12)],1);
    begin D.Step(1688); goto B1688 end;
  B1688:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v4 > 255);
    if v5=0 then begin D.Step(1688); goto B1688 end else begin D.Step(1704); goto B1704 end;
  B1704:
    v1 := D.Check(D.Frame^+6);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+163;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(64) + (v5));
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := LongInt(Int64(v6) + (v8));
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(v9);
    PC := 1725;
    D.Invoke(D.Target(5),2);
    Exit;
  B1725:
    D.Release(1);
    PC := 1728;
    D.Enter(11,D.Frame^);
    Exit;
  B1728:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(4096);
    PC := 1736;
    D.Invoke(D.Target(5),28);
    Exit;
  B1736:
    PC := 1737;
    D.Enter(11,D.Frame^);
    Exit;
  B1737:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 1744;
    D.Invoke(D.Target(5),31);
    Exit;
  B1744:
    PC := 1745;
    D.Enter(11,D.Frame^);
    Exit;
  B1745:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(12),6);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1754;
    D.Invoke(D.Target(5),31);
    Exit;
  B1754:
    PC := 1755;
    D.Enter(11,D.Frame^);
    Exit;
  B1755:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(11),2);
    v3 := D.ExternalWord(D.Target(12),2);
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1766;
    D.Invoke(D.Target(5),31);
    Exit;
  B1766:
    PC := 1767;
    D.Enter(11,D.Frame^);
    Exit;
  B1767:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1819); goto B1819 end else begin D.Step(1772); goto B1772 end;
  B1772:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1781); goto B1781 end else begin D.Step(1778); goto B1778 end;
  B1778:
    D.Trap('TRAP 72');
    Exit;
  B1781:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1790); goto B1790 end else begin D.Step(1787); goto B1787 end;
  B1787:
    D.Trap('TRAP 72');
    Exit;
  B1790:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(11),2);
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1801;
    D.Invoke(D.Target(5),33);
    Exit;
  B1801:
    PC := 1802;
    D.Enter(11,D.Frame^);
    Exit;
  B1802:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(11),2);
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1813;
    D.Invoke(D.Target(5),33);
    Exit;
  B1813:
    PC := 1814;
    D.Enter(11,D.Frame^);
    Exit;
  B1814:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    D.Words[D.Global(3)] := v2;
    begin D.Step(1767); goto B1767 end;
  B1819:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(12),3);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1830;
    D.Invoke(D.Target(5),31);
    Exit;
  B1830:
    PC := 1831;
    D.Enter(11,D.Frame^);
    Exit;
  B1831:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.ExternalWord(D.Target(14),4);
    v4 := LongInt(Int64(v3) + (1));
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1844); goto B1844 end else begin D.Step(1841); goto B1841 end;
  B1841:
    D.Trap('TRAP 72');
    Exit;
  B1844:
    D.Words[D.Check(D.Frame^+7)] := 2;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1853;
    D.Invoke(D.Target(5),31);
    Exit;
  B1853:
    PC := 1854;
    D.Enter(11,D.Frame^);
    Exit;
  B1854:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v3 >= 1);
    if v4=0 then begin D.Step(1892); goto B1892 end else begin D.Step(1866); goto B1866 end;
  B1866:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(14),3);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.ExternalWord(D.Target(14),4);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := LongInt(Int64(v5) + (13));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 1882;
    D.Invoke(D.Target(5),31);
    Exit;
  B1882:
    PC := 1883;
    D.Enter(11,D.Frame^);
    Exit;
  B1883:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1866); goto B1866 end else begin D.Step(1892); goto B1892 end;
  B1892:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.ExternalWord(D.Target(12),20);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1947); goto B1947 end else begin D.Step(1905); goto B1905 end;
  B1905:
    v1 := D.ExternalWord(D.Target(12),11);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.ExternalWord(D.Target(12),12);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (3 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+7)];
    if v6=0 then begin D.Step(1938); goto B1938 end else begin D.Step(1919); goto B1919 end;
  B1919:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(12),11);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.ExternalWord(D.Target(12),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(2);
    PC := 1937;
    D.Invoke(D.Target(5),31);
    Exit;
  B1937:
    PC := 1938;
    D.Enter(11,D.Frame^);
    Exit;
  B1938:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1905); goto B1905 end else begin D.Step(1947); goto B1947 end;
  B1947:
    D.Words[D.Check(D.Frame^+8)] := 1;
    v1 := D.ExternalWord(D.Target(12),21);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(2058); goto B2058 end else begin D.Step(1960); goto B1960 end;
  B1960:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(12),13);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.ExternalWord(D.Target(12),14);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*3);
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 1975;
    D.Invoke(D.Target(5),31);
    Exit;
  B1975:
    PC := 1976;
    D.Enter(11,D.Frame^);
    Exit;
  B1976:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(12),13);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.ExternalWord(D.Target(12),14);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*3);
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 1993;
    D.Invoke(D.Target(5),31);
    Exit;
  B1993:
    PC := 1994;
    D.Enter(11,D.Frame^);
    Exit;
  B1994:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(12),15);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.ExternalWord(D.Target(12),16);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(255);
    PC := 2011;
    D.IndirectCall();
    Exit;
  B2011:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2013); goto B2013 end;
  B2013:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(2032); goto B2032 end else begin D.Step(2019); goto B2019 end;
  B2019:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(2032); goto B2032 end else begin D.Step(2027); goto B2027 end;
  B2027:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2013); goto B2013 end;
  B2032:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2048;
    D.Invoke(D.Target(5),31);
    Exit;
  B2048:
    PC := 2049;
    D.Enter(11,D.Frame^);
    Exit;
  B2049:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1960); goto B1960 end else begin D.Step(2058); goto B2058 end;
  B2058:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 2063;
    D.Invoke(D.Target(5),3);
    Exit;
  B2063:
    PC := 2064;
    D.Enter(11,D.Frame^);
    Exit;
  B2064:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B2065, B2081, B2087, B2090, B2093, B2099, B2105, B2109, B2113, B2126, B2164, B2176, B2191, B2199, B2205, B2234, B2244;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      2065: goto B2065;
      2081: goto B2081;
      2087: goto B2087;
      2090: goto B2090;
      2093: goto B2093;
      2099: goto B2099;
      2105: goto B2105;
      2109: goto B2109;
      2113: goto B2113;
      2126: goto B2126;
      2164: goto B2164;
      2176: goto B2176;
      2191: goto B2191;
      2199: goto B2199;
      2205: goto B2205;
      2234: goto B2234;
      2244: goto B2244;
    else D.Trap('invalid continuation') end;
  B2065:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.ResultWord(0); begin D.Step(2087); goto B2087 end end else begin D.Step(2081); goto B2081 end;
  B2081:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 69);
    D.ResultWord(v4);
    begin D.Step(2087); goto B2087 end;
  B2087:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2093); goto B2093 end else begin D.Step(2090); goto B2090 end;
  B2090:
    D.Trap('TRAP 72');
    Exit;
  B2093:
    v1 := D.ExternalWord(D.Target(12),21);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2109); goto B2109 end else begin D.Step(2099); goto B2099 end;
  B2099:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.SaveValues();
    PC := 2105;
    D.Invoke(D.Target(12),3);
    Exit;
  B2105:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    begin D.Step(2113); goto B2113 end;
  B2109:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+7)] := 0;
    begin D.Step(2113); goto B2113 end;
  B2113:
    v1 := D.ExternalWord(D.Target(12),15);
    v2 := D.ExternalWord(D.Target(12),16);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(2176); goto B2176 end else begin D.Step(2126); goto B2126 end;
  B2126:
    v1 := D.ExternalWord(D.Target(12),15);
    v2 := D.ExternalWord(D.Target(12),16);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v1)+(0))] := v5;
    v6 := D.ExternalWord(D.Target(12),13);
    v7 := D.ExternalWord(D.Target(12),14);
    if (0<0) or (0>v7) then D.Trap('range');
    v8 := D.Check(Int64(v6)+Int64(0)*3);
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.ExternalWord(D.Target(12),2);
    D.Words[D.Check(Int64(v10)+0)] := 1;
    v11 := D.ExternalWord(D.Target(12),2);
    D.Words[D.Check(Int64(v11)+2)] := 2;
    D.ResultWord(0);
    PC := 2164;
    D.Invoke(D.Target(11),2);
    Exit;
  B2164:
    v1 := D.ExternalWord(D.Target(12),2);
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.ExternalWord(D.Target(12),2);
    D.Words[D.Check(Int64(v2)+3)] := 0;
    begin D.Step(2199); goto B2199 end;
  B2176:
    v1 := D.ExternalWord(D.Target(12),15);
    v2 := D.ExternalWord(D.Target(12),16);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v3 <> v6);
    if v7=0 then begin D.Step(2199); goto B2199 end else begin D.Step(2191); goto B2191 end;
  B2191:
    v1 := D.Pool()+164;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2199;
    D.Enter(1,D.Frame^);
    Exit;
  B2199:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 2205;
    D.Invoke(D.Target(2),8);
    Exit;
  B2205:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+2)] := 70;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+6)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+3)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v10)+1)] := 0;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v11) + (5));
    D.ResultWord(v12);
    D.ResultWord(9);
    PC := 2234;
    D.Invoke(D.Target(2),8);
    Exit;
  B2234:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(Int64(v2)+2)] := 4;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 2244;
    D.Invoke(D.Target(12),2);
    Exit;
  B2244:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v7)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    D.Words[D.Check(Int64(v12)+5)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    D.Words[D.Check(Int64(v14)+6)] := 2147483520;
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+5)];
    D.Words[D.Check(Int64(v16)+4)] := 2147483520;
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(Int64(v17)+5)];
    D.Words[D.Check(Int64(v18)+3)] := 2147483520;
    v19 := D.ExternalWord(D.Target(12),11);
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := D.Words[D.Check(Int64(v20)+5)];
    v22 := D.Words[D.Check(Int64(v21)+7)];
    v23 := D.ExternalWord(D.Target(12),12);
    if (v22<0) or (v22>v23) then D.Trap('range');
    v24 := LongInt(Cardinal(v22) shl (3 and 31));
    v25 := LongInt(Int64(v19) + (v24));
    D.Words[D.Check(Int64(v25)+5)] := 1;
    v26 := D.Words[D.Check(D.Frame^+5)];
    v27 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v26)+0)] := v27;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B2291, B2300, B2304, B2322, B2333, B2352, B2360, B2376, B2389, B2400, B2402, B2412, B2421, B2423, B2427, B2428;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2291: goto B2291;
      2300: goto B2300;
      2304: goto B2304;
      2322: goto B2322;
      2333: goto B2333;
      2352: goto B2352;
      2360: goto B2360;
      2376: goto B2376;
      2389: goto B2389;
      2400: goto B2400;
      2402: goto B2402;
      2412: goto B2412;
      2421: goto B2421;
      2423: goto B2423;
      2427: goto B2427;
      2428: goto B2428;
    else D.Trap('invalid continuation') end;
  B2291:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Global(6)] := 1;
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2300;
    D.Enter(12,D.Frame^);
    Exit;
  B2300:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2304;
    D.Invoke(D.Target(13),1);
    Exit;
  B2304:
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
    PC := 2322;
    D.Invoke(D.Target(2),10);
    Exit;
  B2322:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.ExternalWord(D.Target(14),4);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2352); goto B2352 end else begin D.Step(2333); goto B2333 end;
  B2333:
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
    if v7=0 then begin D.Step(2333); goto B2333 end else begin D.Step(2352); goto B2352 end;
  B2352:
    v1 := D.ExternalWord(D.Target(11),4);
    D.Words[D.Global(5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    PC := 2360;
    D.Invoke(D.Target(15),1);
    Exit;
  B2360:
    D.Words[D.Global(3)] := 2147483520;
    v1 := D.Global(3);
    D.Words[D.Global(4)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v2 := D.ExternalWord(D.Target(14),4);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2421); goto B2421 end else begin D.Step(2376); goto B2376 end;
  B2376:
    v1 := D.ExternalWord(D.Target(14),3);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.ExternalWord(D.Target(14),4);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(2402); goto B2402 end else begin D.Step(2389); goto B2389 end;
  B2389:
    v1 := D.Pool()+168;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2400;
    D.Enter(1,D.Frame^);
    Exit;
  B2400:
    D.Release(1);
    begin D.Step(2402); goto B2402 end;
  B2402:
    v1 := D.ExternalWord(D.Target(14),3);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.ExternalWord(D.Target(14),4);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v4);
    PC := 2412;
    D.Enter(4,D.Frame^);
    Exit;
  B2412:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2376); goto B2376 end else begin D.Step(2421); goto B2421 end;
  B2421:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 2423;
    D.Enter(5,D.Frame^);
    Exit;
  B2423:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2427;
    D.Enter(9,D.Frame^);
    Exit;
  B2427:
    PC := 2428;
    D.Enter(10,D.Frame^);
    Exit;
  B2428:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B2429, B2439, B2443;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2429: goto B2429;
      2439: goto B2439;
      2443: goto B2443;
    else D.Trap('invalid continuation') end;
  B2429:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(6)] := 0;
    v3 := D.Check(D.Frame^+5);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2439;
    D.Enter(12,D.Frame^);
    Exit;
  B2439:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2443;
    D.Invoke(D.Target(13),1);
    Exit;
  B2443:
    v1 := D.ExternalWord(D.Target(11),4);
    D.Words[D.Global(5)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B2448, B2469, B2490, B2509, B2524, B2545, B2565, B2584, B2605, B2608;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2448: goto B2448;
      2469: goto B2469;
      2490: goto B2490;
      2509: goto B2509;
      2524: goto B2524;
      2545: goto B2545;
      2565: goto B2565;
      2584: goto B2584;
      2605: goto B2605;
      2608: goto B2608;
    else D.Trap('invalid continuation') end;
  B2448:
    D.Words[D.ExternalAddress(D.Target(12),19)] := 0;
    v1 := D.ExternalAddress(D.Target(12),9);
    v2 := D.ExternalAddress(D.Target(12),10);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(20);
    D.ResultWord(16);
    PC := 2469;
    D.Invoke(D.Target(2),10);
    Exit;
  B2469:
    D.Words[D.ExternalAddress(D.Target(12),20)] := 0;
    v1 := D.ExternalAddress(D.Target(12),11);
    v2 := D.ExternalAddress(D.Target(12),12);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(20);
    D.ResultWord(32);
    PC := 2490;
    D.Invoke(D.Target(2),10);
    Exit;
  B2490:
    D.Words[D.ExternalAddress(D.Target(12),21)] := 0;
    v1 := D.ExternalAddress(D.Target(12),13);
    v2 := D.ExternalAddress(D.Target(12),14);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(12);
    PC := 2509;
    D.Invoke(D.Target(2),10);
    Exit;
  B2509:
    v1 := D.ExternalAddress(D.Target(12),15);
    v2 := D.ExternalAddress(D.Target(12),16);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(4);
    PC := 2524;
    D.Invoke(D.Target(2),10);
    Exit;
  B2524:
    D.Words[D.ExternalAddress(D.Target(12),22)] := 0;
    v1 := D.ExternalAddress(D.Target(12),17);
    v2 := D.ExternalAddress(D.Target(12),18);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(20);
    D.ResultWord(40);
    PC := 2545;
    D.Invoke(D.Target(2),10);
    Exit;
  B2545:
    D.Words[D.ExternalAddress(D.Target(12),8)] := 0;
    v1 := D.ExternalAddress(D.Target(12),6);
    v2 := D.ExternalAddress(D.Target(12),7);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(100);
    D.ResultWord(1);
    PC := 2565;
    D.Invoke(D.Target(2),10);
    Exit;
  B2565:
    D.Words[D.ExternalAddress(D.Target(12),5)] := 0;
    v1 := D.ExternalAddress(D.Target(12),3);
    v2 := D.ExternalAddress(D.Target(12),4);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(8);
    PC := 2584;
    D.Invoke(D.Target(2),10);
    Exit;
  B2584:
    D.Words[D.ExternalAddress(D.Target(11),4)] := 0;
    v1 := D.ExternalAddress(D.Target(11),2);
    v2 := D.ExternalAddress(D.Target(11),3);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1000);
    D.ResultWord(1);
    PC := 2605;
    D.Invoke(D.Target(2),10);
    Exit;
  B2605:
    PC := 2608;
    D.Invoke(D.Target(8),2);
    Exit;
  B2608:
    v1 := D.Token(0,13);
    D.Words[D.ExternalAddress(D.Target(1),4)] := v1;
    v2 := D.Token(0,14);
    D.Words[D.ExternalAddress(D.Target(1),3)] := v2;
    v3 := D.Token(0,8);
    D.Words[D.ExternalAddress(D.Target(1),5)] := v3;
    v4 := D.Token(0,6);
    D.Words[D.ExternalAddress(D.Target(1),6)] := v4;
    D.Words[D.Global(5)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2635;
  var v1: LongInt;
  begin
    case PC of
      2635: goto B2635;
    else D.Trap('invalid continuation') end;
  B2635:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    v1 := D.Token(0,15);
    D.Words[D.ExternalAddress(D.Target(1),2)] := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    64..88: Routine1;
    89..147: Routine2;
    148..186: Routine3;
    187..371: Routine4;
    372..477: Routine5;
    478..524: Routine7;
    525..1127: Routine6;
    1128..1459: Routine8;
    1462..1550: Routine9;
    1573..1591: Routine11;
    1594..2064: Routine10;
    2065..2244: Routine12;
    2291..2428: Routine13;
    2429..2443: Routine14;
    2448..2608: Routine15;
    2635..2635: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
