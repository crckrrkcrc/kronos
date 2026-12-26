unit ExAot714_pcGenDesig;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from kr/pcGenDesig.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init714(var Image: TCodeModule);
procedure Run714(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init714(var Image: TCodeModule);
  const DataBytes: array[0..1087] of Byte = (
    112,99,71,101,110,68,101,115,105,103,0,0,117,110,100,101,102,105,110,101,100,32,101,114,114,111,114,44,32,99,111,109,
    112,105,108,97,116,105,111,110,32,102,97,117,108,116,0,0,117,110,114,101,97,108,105,122,101,100,44,32,99,111,109,112,
    105,108,97,116,105,111,110,32,102,97,117,108,116,0,0,0,105,110,99,111,109,112,97,116,105,98,108,101,32,116,121,112,
    101,115,0,0,114,97,110,103,101,32,99,104,101,99,107,32,118,105,111,108,97,116,105,111,110,0,0,0,166,2,0,0,
    187,2,0,0,119,2,0,0,143,2,0,0,220,2,0,0,16,3,0,0,28,3,0,0,253,2,0,0,6,3,0,0,
    47,3,0,0,91,3,0,0,138,3,0,0,172,3,0,0,209,3,0,0,85,4,0,0,0,4,0,0,15,4,0,0,
    38,4,0,0,61,4,0,0,75,4,0,0,115,4,0,0,159,4,0,0,198,4,0,0,234,4,0,0,7,5,0,0,
    97,5,0,0,45,5,0,0,55,5,0,0,70,5,0,0,85,5,0,0,109,5,0,0,194,5,0,0,221,5,0,0,
    154,5,0,0,170,5,0,0,255,5,0,0,44,6,0,0,20,6,0,0,25,6,0,0,33,6,0,0,97,103,103,114,
    101,103,97,116,101,32,115,105,122,101,32,109,117,115,116,32,98,101,32,99,111,110,115,116,97,110,116,0,97,103,103,114,
    101,103,97,116,101,32,115,105,122,101,32,109,117,115,116,32,98,101,32,99,111,110,115,116,97,110,116,0,102,12,0,0,
    134,12,0,0,94,12,0,0,134,12,0,0,134,12,0,0,134,12,0,0,110,12,0,0,61,12,0,0,78,12,0,0,
    53,12,0,0,78,12,0,0,78,12,0,0,78,12,0,0,69,12,0,0,222,11,0,0,12,12,0,0,214,11,0,0,
    12,12,0,0,12,12,0,0,12,12,0,0,230,11,0,0,116,111,111,32,109,97,110,121,32,109,111,100,117,108,101,115,
    32,105,110,32,105,109,112,111,114,116,0,0,36,16,0,0,82,16,0,0,82,16,0,0,46,16,0,0,75,16,0,0,
    237,15,0,0,18,16,0,0,18,16,0,0,243,15,0,0,2,16,0,0,66,15,0,0,211,15,0,0,211,15,0,0,
    137,15,0,0,189,15,0,0,4,15,0,0,49,15,0,0,49,15,0,0,24,15,0,0,36,15,0,0,103,17,0,0,
    124,17,0,0,124,17,0,0,78,17,0,0,78,17,0,0,15,17,0,0,53,17,0,0,53,17,0,0,244,16,0,0,
    244,16,0,0,131,16,0,0,196,16,0,0,196,16,0,0,153,16,0,0,153,16,0,0,109,117,115,116,32,98,101,32,
    97,114,114,97,121,0,0,0,109,117,115,116,32,98,101,32,100,121,110,97,114,114,0,0,109,117,115,116,32,98,101,32,
    100,121,110,97,114,114,0,0,97,99,99,101,115,115,32,108,111,97,100,105,110,103,32,102,97,105,108,101,100,0,0,0,
    57,21,0,0,66,21,0,0,71,21,0,0,121,21,0,0,121,21,0,0,96,21,0,0,121,21,0,0,121,21,0,0,
    121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,
    121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,
    121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,
    115,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,110,21,0,0,121,21,0,0,
    121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,
    121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,
    121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,121,21,0,0,81,21,0,0,91,21,0,0,121,21,0,0,
    121,21,0,0,121,21,0,0,86,21,0,0,76,21,0,0,134,21,0,0,52,2,0,0,136,0,0,0,209,1,0,0,
    142,1,0,0,72,1,0,0,253,0,0,0,187,0,0,0,4,2,0,0,102,2,0,0,113,5,0,0,33,21,0,0,
    29,3,0,0,98,4,0,0,57,6,0,0,91,6,0,0,109,6,0,0,158,6,0,0,129,6,0,0,116,8,0,0,
    189,9,0,0,231,12,0,0,252,12,0,0,86,13,0,0,94,19,0,0,180,13,0,0,5,14,0,0,100,16,0,0,
    63,18,0,0,243,19,0,0,69,20,0,0,133,20,0,0,221,20,0,0,252,20,0,0,2,0,0,0,5,0,0,0);

  begin with Image do begin
    Name := 'pcGenDesig'; Path := Name+'.pas';
    Pool := 236; Procs := 34; Code := Procs;
    Multi := 1; Extra := 5;
    Globals := 35; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 715;
    Imports[1].Target := 713;
    Imports[2].Target := 55;
    Imports[3].Target := 234;
    Imports[4].Target := 231;
    Imports[5].Target := 226;
    Imports[6].Target := 862;
    Imports[7].Target := 227;
  end end;

procedure Run714(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B136, B144, B157;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      136: goto B136;
      144: goto B144;
      157: goto B157;
    else D.Trap('invalid continuation') end;
  B136:
    D.Reserve(1);
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(157); goto B157 end else begin D.Step(144); goto B144 end;
  B144:
    v1 := D.Global(9);
    v2 := D.Global(10);
    v3 := D.Words[D.Global(21)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(16);
    PC := 157;
    D.Invoke(D.Target(3),10);
    Exit;
  B157:
    v1 := D.Words[D.Global(9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(21)];
    v3 := D.Words[D.Global(10)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.Words[D.Check(Int64(v5)+0)] := 2;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+1)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+2)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+3)] := 0;
    v9 := D.Global(21);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Global(21)];
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B187, B196, B209;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      187: goto B187;
      196: goto B196;
      209: goto B209;
    else D.Trap('invalid continuation') end;
  B187:
    D.Reserve(1);
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Global(18)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(209); goto B209 end else begin D.Step(196); goto B196 end;
  B196:
    v1 := D.Global(17);
    v2 := D.Global(18);
    v3 := D.Words[D.Global(24)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(32);
    PC := 209;
    D.Invoke(D.Target(3),10);
    Exit;
  B209:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(24)];
    v3 := D.Words[D.Global(18)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (3 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.Words[D.Check(Int64(v5)+0)] := 5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+1)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+2)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+3)] := 0;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+4)] := 5;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+5)] := 0;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+6)] := 0;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+7)] := 0;
    v13 := D.Global(24);
    Inc(D.Words[D.Check(v13)],1);
    v14 := D.Words[D.Global(24)];
    v15 := LongInt(Int64(v14) - (1));
    D.ResultWord(v15);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B253, B265, B278, B291, B320;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      253: goto B253;
      265: goto B265;
      278: goto B278;
      291: goto B291;
      320: goto B320;
    else D.Trap('invalid continuation') end;
  B253:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(4)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(278); goto B278 end else begin D.Step(265); goto B265 end;
  B265:
    v1 := D.Global(3);
    v2 := D.Global(4);
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(8);
    PC := 278;
    D.Invoke(D.Target(3),10);
    Exit;
  B278:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(320); goto B320 end else begin D.Step(291); goto B291 end;
  B291:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Global(3)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(4)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := LongInt(Int64(v7) + (v7));
    v10 := LongInt(Int64(v6) + (v9));
    D.Words[D.Check(Int64(v10)+1)] := 0;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(291); goto B291 end else begin D.Step(320); goto B320 end;
  B320:
    v1 := D.Global(5);
    v2 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B328, B336, B339, B348, B361, B374, B390;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      328: goto B328;
      336: goto B336;
      339: goto B339;
      348: goto B348;
      361: goto B361;
      374: goto B374;
      390: goto B390;
    else D.Trap('invalid continuation') end;
  B328:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(339); goto B339 end else begin D.Step(336); goto B336 end;
  B336:
    D.Trap('TRAP 72');
    Exit;
  B339:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(7)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(361); goto B361 end else begin D.Step(348); goto B348 end;
  B348:
    v1 := D.Global(6);
    v2 := D.Global(7);
    v3 := D.Words[D.Global(8)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 361;
    D.Invoke(D.Target(3),10);
    Exit;
  B361:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(390); goto B390 end else begin D.Step(374); goto B374 end;
  B374:
    v1 := D.Words[D.Global(6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(374); goto B374 end else begin D.Step(390); goto B390 end;
  B390:
    v1 := D.Global(8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B398, B406, B418, B429;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      398: goto B398;
      406: goto B406;
      418: goto B418;
      429: goto B429;
    else D.Trap('invalid continuation') end;
  B398:
    D.Reserve(1);
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(429); goto B429 end else begin D.Step(406); goto B406 end;
  B406:
    v1 := D.Global(13);
    v2 := D.Global(14);
    v3 := D.Words[D.Global(23)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(8);
    PC := 418;
    D.Invoke(D.Target(3),10);
    Exit;
  B418:
    v1 := D.Global(15);
    v2 := D.Global(16);
    v3 := D.Words[D.Global(14)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 429;
    D.Invoke(D.Target(3),10);
    Exit;
  B429:
    v1 := D.Words[D.Global(13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Global(14)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    v9 := D.Words[D.Global(15)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Global(23)];
    v11 := D.Words[D.Global(16)];
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := -(1);
    D.Words[D.Check(Int64(v9)+(v10))] := v12;
    v13 := D.Global(23);
    Inc(D.Words[D.Check(v13)],1);
    v14 := D.Words[D.Global(23)];
    v15 := LongInt(Int64(v14) - (1));
    D.ResultWord(v15);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B465, B473, B486;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      465: goto B465;
      473: goto B473;
      486: goto B486;
    else D.Trap('invalid continuation') end;
  B465:
    D.Reserve(1);
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(486); goto B486 end else begin D.Step(473); goto B473 end;
  B473:
    v1 := D.Global(11);
    v2 := D.Global(12);
    v3 := D.Words[D.Global(22)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(16);
    PC := 486;
    D.Invoke(D.Target(3),10);
    Exit;
  B486:
    v1 := D.Words[D.Global(11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(12)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+1)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+2)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+3)] := 4;
    v9 := D.Global(22);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Global(22)];
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B516, B523, B535;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      516: goto B516;
      523: goto B523;
      535: goto B535;
    else D.Trap('invalid continuation') end;
  B516:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Global(20)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(535); goto B535 end else begin D.Step(523); goto B523 end;
  B523:
    v1 := D.Global(19);
    v2 := D.Global(20);
    v3 := D.Words[D.Global(25)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(8);
    PC := 535;
    D.Invoke(D.Target(3),10);
    Exit;
  B535:
    v1 := D.Words[D.Global(19)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(25)];
    v3 := D.Words[D.Global(20)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v8 := D.Global(25);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Global(25)];
    v10 := LongInt(Int64(v9) - (1));
    D.ResultWord(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B564, B575;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      564: goto B564;
      575: goto B575;
    else D.Trap('invalid continuation') end;
  B564:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 575;
    D.Invoke(D.Target(3),8);
    Exit;
  B575:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>92) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v3)+4)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+3)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v5)+6)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+5)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v7)+7)] := 0;
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v8)+0)] := 0;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.ExternalWord(D.Target(8),6);
    D.Words[D.Check(Int64(v9)+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B614, B628, B631, B635, B644, B655, B660, B665, B667, B674, B678, B686, B695, B699, B707, B712, B714, B723, B728, B732, B737, B744, B755, B761, B765, B770, B774, B779, B783, B784, B796;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      614: goto B614;
      628: goto B628;
      631: goto B631;
      635: goto B635;
      644: goto B644;
      655: goto B655;
      660: goto B660;
      665: goto B665;
      667: goto B667;
      674: goto B674;
      678: goto B678;
      686: goto B686;
      695: goto B695;
      699: goto B699;
      707: goto B707;
      712: goto B712;
      714: goto B714;
      723: goto B723;
      728: goto B728;
      732: goto B732;
      737: goto B737;
      744: goto B744;
      755: goto B755;
      761: goto B761;
      765: goto B765;
      770: goto B770;
      774: goto B774;
      779: goto B779;
      783: goto B783;
      784: goto B784;
      796: goto B796;
    else D.Trap('invalid continuation') end;
  B614:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+31;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((v4>=0) and (v4<=8));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(783); goto B783 end else begin D.Step(628); goto B628 end;
  B628:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B631:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=0 then begin D.Step(796); goto B796 end else begin D.Step(635); goto B635 end;
  B635:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := SarLongInt(v4,5 and 31);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 644;
    D.Invoke(D.Target(7),24);
    Exit;
  B644:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (31);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B655:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(667); goto B667 end else begin D.Step(660); goto B660 end;
  B660:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 665;
    D.Invoke(D.Target(7),15);
    Exit;
  B665:
    begin D.Step(674); goto B674 end;
  B667:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 674;
    D.Invoke(D.Target(7),21);
    Exit;
  B674:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B678:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(8),7);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(796); goto B796 end else begin D.Step(686); goto B686 end;
  B686:
    v1 := D.ExternalWord(D.Target(8),7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v1) - (v3));
    D.ResultWord(v4);
    PC := 695;
    D.Invoke(D.Target(7),25);
    Exit;
  B695:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B699:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(8),7);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(714); goto B714 end else begin D.Step(707); goto B707 end;
  B707:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 712;
    D.Invoke(D.Target(7),19);
    Exit;
  B712:
    begin D.Step(728); goto B728 end;
  B714:
    v1 := D.ExternalWord(D.Target(8),7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v1) - (v3));
    D.ResultWord(v4);
    PC := 723;
    D.Invoke(D.Target(7),25);
    Exit;
  B723:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 728;
    D.Invoke(D.Target(7),20);
    Exit;
  B728:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B732:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(755); goto B755 end else begin D.Step(737); goto B737 end;
  B737:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := SarLongInt(v2,5 and 31);
    D.ResultWord(v3);
    PC := 744;
    D.Invoke(D.Target(7),27);
    Exit;
  B744:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (31);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B755:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 761;
    D.Invoke(D.Target(7),21);
    Exit;
  B761:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B765:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 770;
    D.Invoke(D.Target(7),4);
    Exit;
  B770:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B774:
    D.ResultWord(136);
    PC := 779;
    D.Invoke(D.Target(7),3);
    Exit;
  B779:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B783:
    v1 := D.Argument();
    begin D.Step(784); goto B784 end;
  B784:
    v1 := D.Pool()+12;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 796;
    D.Invoke(D.Target(8),1);
    Exit;
  B796:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B797, B812, B815, B823, B830, B832, B841, B848, B859, B867, B872, B874, B883, B888, B895, B906, B911, B918, B920, B929, B940, B945, B950, B952, B959, B966, B977, B982, B989, B1000, B1006, B1013, B1024, B1031, B1039, B1044, B1051, B1062, B1069, B1081, B1085, B1092, B1099, B1104, B1108, B1109, B1121;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      797: goto B797;
      812: goto B812;
      815: goto B815;
      823: goto B823;
      830: goto B830;
      832: goto B832;
      841: goto B841;
      848: goto B848;
      859: goto B859;
      867: goto B867;
      872: goto B872;
      874: goto B874;
      883: goto B883;
      888: goto B888;
      895: goto B895;
      906: goto B906;
      911: goto B911;
      918: goto B918;
      920: goto B920;
      929: goto B929;
      940: goto B940;
      945: goto B945;
      950: goto B950;
      952: goto B952;
      959: goto B959;
      966: goto B966;
      977: goto B977;
      982: goto B982;
      989: goto B989;
      1000: goto B1000;
      1006: goto B1006;
      1013: goto B1013;
      1024: goto B1024;
      1031: goto B1031;
      1039: goto B1039;
      1044: goto B1044;
      1051: goto B1051;
      1062: goto B1062;
      1069: goto B1069;
      1081: goto B1081;
      1085: goto B1085;
      1092: goto B1092;
      1099: goto B1099;
      1104: goto B1104;
      1108: goto B1108;
      1109: goto B1109;
      1121: goto B1121;
    else D.Trap('invalid continuation') end;
  B797:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+40;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((v4>=0) and (v4<=10));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1108); goto B1108 end else begin D.Step(812); goto B812 end;
  B812:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B815:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(8),7);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(832); goto B832 end else begin D.Step(823); goto B823 end;
  B823:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := SarLongInt(v2,5 and 31);
    D.ResultWord(v3);
    PC := 830;
    D.Invoke(D.Target(7),23);
    Exit;
  B830:
    begin D.Step(848); goto B848 end;
  B832:
    v1 := D.ExternalWord(D.Target(8),7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v1) - (v3));
    D.ResultWord(v4);
    PC := 841;
    D.Invoke(D.Target(7),25);
    Exit;
  B841:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := SarLongInt(v2,5 and 31);
    D.ResultWord(v3);
    PC := 848;
    D.Invoke(D.Target(7),5);
    Exit;
  B848:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := v3 and (31);
    D.Words[D.Check(Int64(v2)+3)] := v4;
    D.ReturnFrame();
    Exit;
  B859:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(8),7);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(874); goto B874 end else begin D.Step(867); goto B867 end;
  B867:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 872;
    D.Invoke(D.Target(7),19);
    Exit;
  B872:
    begin D.Step(888); goto B888 end;
  B874:
    v1 := D.ExternalWord(D.Target(8),7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v1) - (v3));
    D.ResultWord(v4);
    PC := 883;
    D.Invoke(D.Target(7),25);
    Exit;
  B883:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 888;
    D.Invoke(D.Target(7),20);
    Exit;
  B888:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := SarLongInt(v2,5 and 31);
    D.ResultWord(v3);
    PC := 895;
    D.Invoke(D.Target(7),5);
    Exit;
  B895:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (31);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B906:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(920); goto B920 end else begin D.Step(911); goto B911 end;
  B911:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := SarLongInt(v2,5 and 31);
    D.ResultWord(v3);
    PC := 918;
    D.Invoke(D.Target(7),22);
    Exit;
  B918:
    begin D.Step(929); goto B929 end;
  B920:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := SarLongInt(v4,5 and 31);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 929;
    D.Invoke(D.Target(7),24);
    Exit;
  B929:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := v3 and (31);
    D.Words[D.Check(Int64(v2)+3)] := v4;
    D.ReturnFrame();
    Exit;
  B940:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(952); goto B952 end else begin D.Step(945); goto B945 end;
  B945:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 950;
    D.Invoke(D.Target(7),15);
    Exit;
  B950:
    begin D.Step(959); goto B959 end;
  B952:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 959;
    D.Invoke(D.Target(7),21);
    Exit;
  B959:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := SarLongInt(v2,5 and 31);
    D.ResultWord(v3);
    PC := 966;
    D.Invoke(D.Target(7),5);
    Exit;
  B966:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (31);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B977:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1000); goto B1000 end else begin D.Step(982); goto B982 end;
  B982:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := SarLongInt(v2,5 and 31);
    D.ResultWord(v3);
    PC := 989;
    D.Invoke(D.Target(7),27);
    Exit;
  B989:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := v3 and (31);
    D.Words[D.Check(Int64(v2)+3)] := v4;
    D.ReturnFrame();
    Exit;
  B1000:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1006;
    D.Invoke(D.Target(7),21);
    Exit;
  B1006:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := SarLongInt(v2,5 and 31);
    D.ResultWord(v3);
    PC := 1013;
    D.Invoke(D.Target(7),5);
    Exit;
  B1013:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (31);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B1024:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := SarLongInt(v2,5 and 31);
    D.ResultWord(v3);
    PC := 1031;
    D.Invoke(D.Target(7),5);
    Exit;
  B1031:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (31);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.ReturnFrame();
    Exit;
  B1039:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1044;
    D.Invoke(D.Target(7),4);
    Exit;
  B1044:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := SarLongInt(v2,5 and 31);
    D.ResultWord(v3);
    PC := 1051;
    D.Invoke(D.Target(7),5);
    Exit;
  B1051:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (31);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B1062:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := SarLongInt(v2,5 and 31);
    D.ResultWord(v3);
    PC := 1069;
    D.Invoke(D.Target(7),5);
    Exit;
  B1069:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (31);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.ResultWord(136);
    PC := 1081;
    D.Invoke(D.Target(7),3);
    Exit;
  B1081:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B1085:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := SarLongInt(v2,3 and 31);
    D.ResultWord(v3);
    PC := 1092;
    D.Invoke(D.Target(7),5);
    Exit;
  B1092:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (7);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.ReturnFrame();
    Exit;
  B1099:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1104;
    D.Invoke(D.Target(7),5);
    Exit;
  B1104:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    D.ReturnFrame();
    Exit;
  B1108:
    v1 := D.Argument();
    begin D.Step(1109); goto B1109 end;
  B1109:
    v1 := D.Pool()+12;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1121;
    D.Invoke(D.Target(8),1);
    Exit;
  B1121:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1122, B1136, B1139, B1147, B1154, B1162, B1164, B1173, B1178, B1183, B1191, B1196, B1198, B1207, B1212, B1217, B1222, B1227, B1234, B1236, B1245, B1253, B1258, B1263, B1268, B1270, B1277, B1282, B1287, B1292, B1299, B1307, B1309, B1315, B1320, B1325, B1330, B1335, B1340, B1345, B1350, B1355, B1360, B1365, B1369, B1374, B1376, B1377, B1389;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1122: goto B1122;
      1136: goto B1136;
      1139: goto B1139;
      1147: goto B1147;
      1154: goto B1154;
      1162: goto B1162;
      1164: goto B1164;
      1173: goto B1173;
      1178: goto B1178;
      1183: goto B1183;
      1191: goto B1191;
      1196: goto B1196;
      1198: goto B1198;
      1207: goto B1207;
      1212: goto B1212;
      1217: goto B1217;
      1222: goto B1222;
      1227: goto B1227;
      1234: goto B1234;
      1236: goto B1236;
      1245: goto B1245;
      1253: goto B1253;
      1258: goto B1258;
      1263: goto B1263;
      1268: goto B1268;
      1270: goto B1270;
      1277: goto B1277;
      1282: goto B1282;
      1287: goto B1287;
      1292: goto B1292;
      1299: goto B1299;
      1307: goto B1307;
      1309: goto B1309;
      1315: goto B1315;
      1320: goto B1320;
      1325: goto B1325;
      1330: goto B1330;
      1335: goto B1335;
      1340: goto B1340;
      1345: goto B1345;
      1350: goto B1350;
      1355: goto B1355;
      1360: goto B1360;
      1365: goto B1365;
      1369: goto B1369;
      1374: goto B1374;
      1376: goto B1376;
      1377: goto B1377;
      1389: goto B1389;
    else D.Trap('invalid continuation') end;
  B1122:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+51;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((v4>=0) and (v4<=10));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1376); goto B1376 end else begin D.Step(1136); goto B1136 end;
  B1136:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1139:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(8),7);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1164); goto B1164 end else begin D.Step(1147); goto B1147 end;
  B1147:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := SarLongInt(v2,5 and 31);
    D.ResultWord(v3);
    PC := 1154;
    D.Invoke(D.Target(7),23);
    Exit;
  B1154:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (31);
    D.ResultWord(v3);
    PC := 1162;
    D.Invoke(D.Target(7),4);
    Exit;
  B1162:
    begin D.Step(1178); goto B1178 end;
  B1164:
    v1 := D.ExternalWord(D.Target(8),7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v1) - (v3));
    D.ResultWord(v4);
    PC := 1173;
    D.Invoke(D.Target(7),25);
    Exit;
  B1173:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1178;
    D.Invoke(D.Target(7),4);
    Exit;
  B1178:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    begin D.Step(1389); goto B1389 end;
  B1183:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(8),7);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1198); goto B1198 end else begin D.Step(1191); goto B1191 end;
  B1191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1196;
    D.Invoke(D.Target(7),19);
    Exit;
  B1196:
    begin D.Step(1212); goto B1212 end;
  B1198:
    v1 := D.ExternalWord(D.Target(8),7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v1) - (v3));
    D.ResultWord(v4);
    PC := 1207;
    D.Invoke(D.Target(7),25);
    Exit;
  B1207:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1212;
    D.Invoke(D.Target(7),20);
    Exit;
  B1212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1217;
    D.Invoke(D.Target(7),4);
    Exit;
  B1217:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    begin D.Step(1389); goto B1389 end;
  B1222:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1236); goto B1236 end else begin D.Step(1227); goto B1227 end;
  B1227:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := SarLongInt(v2,5 and 31);
    D.ResultWord(v3);
    PC := 1234;
    D.Invoke(D.Target(7),22);
    Exit;
  B1234:
    begin D.Step(1245); goto B1245 end;
  B1236:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := SarLongInt(v4,5 and 31);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1245;
    D.Invoke(D.Target(7),24);
    Exit;
  B1245:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (31);
    D.ResultWord(v3);
    PC := 1253;
    D.Invoke(D.Target(7),4);
    Exit;
  B1253:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    begin D.Step(1389); goto B1389 end;
  B1258:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1270); goto B1270 end else begin D.Step(1263); goto B1263 end;
  B1263:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1268;
    D.Invoke(D.Target(7),15);
    Exit;
  B1268:
    begin D.Step(1277); goto B1277 end;
  B1270:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1277;
    D.Invoke(D.Target(7),21);
    Exit;
  B1277:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1282;
    D.Invoke(D.Target(7),4);
    Exit;
  B1282:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    begin D.Step(1389); goto B1389 end;
  B1287:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1309); goto B1309 end else begin D.Step(1292); goto B1292 end;
  B1292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := SarLongInt(v2,5 and 31);
    D.ResultWord(v3);
    PC := 1299;
    D.Invoke(D.Target(7),27);
    Exit;
  B1299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (31);
    D.ResultWord(v3);
    PC := 1307;
    D.Invoke(D.Target(7),4);
    Exit;
  B1307:
    begin D.Step(1320); goto B1320 end;
  B1309:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1315;
    D.Invoke(D.Target(7),21);
    Exit;
  B1315:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1320;
    D.Invoke(D.Target(7),4);
    Exit;
  B1320:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    begin D.Step(1389); goto B1389 end;
  B1325:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1330;
    D.Invoke(D.Target(7),4);
    Exit;
  B1330:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    begin D.Step(1389); goto B1389 end;
  B1335:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1340;
    D.Invoke(D.Target(7),4);
    Exit;
  B1340:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1345;
    D.Invoke(D.Target(7),4);
    Exit;
  B1345:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    begin D.Step(1389); goto B1389 end;
  B1350:
    D.ResultWord(136);
    PC := 1355;
    D.Invoke(D.Target(7),3);
    Exit;
  B1355:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1360;
    D.Invoke(D.Target(7),4);
    Exit;
  B1360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    begin D.Step(1389); goto B1389 end;
  B1365:
    D.ResultWord(3);
    PC := 1369;
    D.Invoke(D.Target(7),4);
    Exit;
  B1369:
    D.ResultWord(140);
    PC := 1374;
    D.Invoke(D.Target(7),3);
    Exit;
  B1374:
    begin D.Step(1389); goto B1389 end;
  B1376:
    v1 := D.Argument();
    begin D.Step(1377); goto B1377 end;
  B1377:
    v1 := D.Pool()+3;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1389;
    D.Invoke(D.Target(8),1);
    Exit;
  B1389:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1393, B1407, B1419, B1431, B1434, B1438, B1444, B1445, B1449, B1450, B1455, B1460, B1462, B1469, B1473, B1474, B1482, B1486, B1487, B1496, B1500, B1501, B1509, B1514, B1516, B1525, B1530, B1534, B1535, B1540, B1544, B1545, B1551, B1555, B1556, B1560, B1561, B1568, B1569, B1574, B1578, B1579, B1580, B1592;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1393: goto B1393;
      1407: goto B1407;
      1419: goto B1419;
      1431: goto B1431;
      1434: goto B1434;
      1438: goto B1438;
      1444: goto B1444;
      1445: goto B1445;
      1449: goto B1449;
      1450: goto B1450;
      1455: goto B1455;
      1460: goto B1460;
      1462: goto B1462;
      1469: goto B1469;
      1473: goto B1473;
      1474: goto B1474;
      1482: goto B1482;
      1486: goto B1486;
      1487: goto B1487;
      1496: goto B1496;
      1500: goto B1500;
      1501: goto B1501;
      1509: goto B1509;
      1514: goto B1514;
      1516: goto B1516;
      1525: goto B1525;
      1530: goto B1530;
      1534: goto B1534;
      1535: goto B1535;
      1540: goto B1540;
      1544: goto B1544;
      1545: goto B1545;
      1551: goto B1551;
      1555: goto B1555;
      1556: goto B1556;
      1560: goto B1560;
      1561: goto B1561;
      1568: goto B1568;
      1569: goto B1569;
      1574: goto B1574;
      1578: goto B1578;
      1579: goto B1579;
      1580: goto B1580;
      1592: goto B1592;
    else D.Trap('invalid continuation') end;
  B1393:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+62;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := v4 and (31);
    if v5=0 then begin D.Step(1419); goto B1419 end else begin D.Step(1407); goto B1407 end;
  B1407:
    v1 := D.Pool()+12;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1419;
    D.Invoke(D.Target(8),1);
    Exit;
  B1419:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := SarLongInt(v2,5 and 31);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord((v5>=0) and (v5<=8));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(1579); goto B1579 end else begin D.Step(1431); goto B1431 end;
  B1431:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1434:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=0 then begin D.Step(1445); goto B1445 end else begin D.Step(1438); goto B1438 end;
  B1438:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1444;
    D.Invoke(D.Target(7),24);
    Exit;
  B1444:
    D.ReturnFrame();
    Exit;
  B1445:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1449;
    D.Invoke(D.Target(7),22);
    Exit;
  B1449:
    D.ReturnFrame();
    Exit;
  B1450:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1462); goto B1462 end else begin D.Step(1455); goto B1455 end;
  B1455:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1460;
    D.Invoke(D.Target(7),15);
    Exit;
  B1460:
    begin D.Step(1469); goto B1469 end;
  B1462:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1469;
    D.Invoke(D.Target(7),21);
    Exit;
  B1469:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1473;
    D.Invoke(D.Target(7),5);
    Exit;
  B1473:
    D.ReturnFrame();
    Exit;
  B1474:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(8),7);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1487); goto B1487 end else begin D.Step(1482); goto B1482 end;
  B1482:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1486;
    D.Invoke(D.Target(7),23);
    Exit;
  B1486:
    D.ReturnFrame();
    Exit;
  B1487:
    v1 := D.ExternalWord(D.Target(8),7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v1) - (v3));
    D.ResultWord(v4);
    PC := 1496;
    D.Invoke(D.Target(7),25);
    Exit;
  B1496:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1500;
    D.Invoke(D.Target(7),5);
    Exit;
  B1500:
    D.ReturnFrame();
    Exit;
  B1501:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(8),7);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1516); goto B1516 end else begin D.Step(1509); goto B1509 end;
  B1509:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1514;
    D.Invoke(D.Target(7),19);
    Exit;
  B1514:
    begin D.Step(1530); goto B1530 end;
  B1516:
    v1 := D.ExternalWord(D.Target(8),7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v1) - (v3));
    D.ResultWord(v4);
    PC := 1525;
    D.Invoke(D.Target(7),25);
    Exit;
  B1525:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1530;
    D.Invoke(D.Target(7),20);
    Exit;
  B1530:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1534;
    D.Invoke(D.Target(7),5);
    Exit;
  B1534:
    D.ReturnFrame();
    Exit;
  B1535:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1545); goto B1545 end else begin D.Step(1540); goto B1540 end;
  B1540:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1544;
    D.Invoke(D.Target(7),27);
    Exit;
  B1544:
    D.ReturnFrame();
    Exit;
  B1545:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1551;
    D.Invoke(D.Target(7),21);
    Exit;
  B1551:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1555;
    D.Invoke(D.Target(7),5);
    Exit;
  B1555:
    D.ReturnFrame();
    Exit;
  B1556:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1560;
    D.Invoke(D.Target(7),5);
    Exit;
  B1560:
    D.ReturnFrame();
    Exit;
  B1561:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v4);
    PC := 1568;
    D.Invoke(D.Target(7),4);
    Exit;
  B1568:
    D.ReturnFrame();
    Exit;
  B1569:
    D.ResultWord(136);
    PC := 1574;
    D.Invoke(D.Target(7),3);
    Exit;
  B1574:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1578;
    D.Invoke(D.Target(7),5);
    Exit;
  B1578:
    D.ReturnFrame();
    Exit;
  B1579:
    v1 := D.Argument();
    begin D.Step(1580); goto B1580 end;
  B1580:
    v1 := D.Pool()+12;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1592;
    D.Invoke(D.Target(8),1);
    Exit;
  B1592:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1593, B1602, B1610, B1616, B1621, B1626;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1593: goto B1593;
      1602: goto B1602;
      1610: goto B1610;
      1616: goto B1616;
      1621: goto B1621;
      1626: goto B1626;
    else D.Trap('invalid continuation') end;
  B1593:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := -(v3);
    D.ResultWord(v4);
    PC := 1602;
    D.Invoke(D.Target(7),5);
    Exit;
  B1602:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3 < 31);
    if v4=0 then begin D.Step(1621); goto B1621 end else begin D.Step(1610); goto B1610 end;
  B1610:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    PC := 1616;
    D.Invoke(D.Target(7),4);
    Exit;
  B1616:
    D.ResultWord(199);
    PC := 1621;
    D.Invoke(D.Target(7),3);
    Exit;
  B1621:
    D.ResultWord(173);
    PC := 1626;
    D.Invoke(D.Target(7),3);
    Exit;
  B1626:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1627, B1632, B1644;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1627: goto B1627;
      1632: goto B1632;
      1644: goto B1644;
    else D.Trap('invalid continuation') end;
  B1627:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=0 then begin D.Step(1644); goto B1644 end else begin D.Step(1632); goto B1632 end;
  B1632:
    v1 := D.Pool()+12;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1644;
    D.Invoke(D.Target(8),1);
    Exit;
  B1644:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1645, B1652, B1664;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1645: goto B1645;
      1652: goto B1652;
      1664: goto B1664;
    else D.Trap('invalid continuation') end;
  B1645:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(1664); goto B1664 end else begin D.Step(1652); goto B1652 end;
  B1652:
    v1 := D.Pool()+12;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1664;
    D.Invoke(D.Target(8),1);
    Exit;
  B1664:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1665, B1673, B1678, B1680, B1693;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1665: goto B1665;
      1673: goto B1673;
      1678: goto B1678;
      1680: goto B1680;
      1693: goto B1693;
    else D.Trap('invalid continuation') end;
  B1665:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := Ord(v3 < v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1678); goto B1678 end end else begin D.Step(1673); goto B1673 end;
  B1673:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(1678); goto B1678 end;
  B1678:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1693); goto B1693 end else begin D.Step(1680); goto B1680 end;
  B1680:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+25;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1693;
    D.Invoke(D.Target(8),1);
    Exit;
  B1693:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1694, B1711, B1714, B1724, B1727, B1738, B1745, B1754, B1766, B1778, B1782, B1786, B1792, B1796, B1800, B1836, B1840, B1844, B1852, B1855, B1867, B1871, B1876, B1882, B1887, B1890, B1902, B1906, B1911, B1917, B1922, B1927, B1932, B1936, B1940, B1948, B1950, B1953, B1958, B1963, B1968, B1972, B1977, B1981, B1986, B1991, B1996, B2000, B2007, B2009, B2014, B2019, B2024, B2029, B2035, B2040, B2045, B2047, B2057, B2061, B2066, B2069, B2071, B2084, B2095, B2100, B2103, B2109, B2114, B2119, B2121, B2134, B2143, B2147, B2153, B2158, B2163;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1694: goto B1694;
      1711: goto B1711;
      1714: goto B1714;
      1724: goto B1724;
      1727: goto B1727;
      1738: goto B1738;
      1745: goto B1745;
      1754: goto B1754;
      1766: goto B1766;
      1778: goto B1778;
      1782: goto B1782;
      1786: goto B1786;
      1792: goto B1792;
      1796: goto B1796;
      1800: goto B1800;
      1836: goto B1836;
      1840: goto B1840;
      1844: goto B1844;
      1852: goto B1852;
      1855: goto B1855;
      1867: goto B1867;
      1871: goto B1871;
      1876: goto B1876;
      1882: goto B1882;
      1887: goto B1887;
      1890: goto B1890;
      1902: goto B1902;
      1906: goto B1906;
      1911: goto B1911;
      1917: goto B1917;
      1922: goto B1922;
      1927: goto B1927;
      1932: goto B1932;
      1936: goto B1936;
      1940: goto B1940;
      1948: goto B1948;
      1950: goto B1950;
      1953: goto B1953;
      1958: goto B1958;
      1963: goto B1963;
      1968: goto B1968;
      1972: goto B1972;
      1977: goto B1977;
      1981: goto B1981;
      1986: goto B1986;
      1991: goto B1991;
      1996: goto B1996;
      2000: goto B2000;
      2007: goto B2007;
      2009: goto B2009;
      2014: goto B2014;
      2019: goto B2019;
      2024: goto B2024;
      2029: goto B2029;
      2035: goto B2035;
      2040: goto B2040;
      2045: goto B2045;
      2047: goto B2047;
      2057: goto B2057;
      2061: goto B2061;
      2066: goto B2066;
      2069: goto B2069;
      2071: goto B2071;
      2084: goto B2084;
      2095: goto B2095;
      2100: goto B2100;
      2103: goto B2103;
      2109: goto B2109;
      2114: goto B2114;
      2119: goto B2119;
      2121: goto B2121;
      2134: goto B2134;
      2143: goto B2143;
      2147: goto B2147;
      2153: goto B2153;
      2158: goto B2158;
      2163: goto B2163;
    else D.Trap('invalid continuation') end;
  B1694:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Check(D.Frame^+6);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1711;
    D.Invoke(D.Target(8),11);
    Exit;
  B1711:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1714;
    D.Enter(15,D.Frame^);
    Exit;
  B1714:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1724;
    D.Invoke(D.Target(8),12);
    Exit;
  B1724:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 1727;
    D.Enter(15,D.Frame^);
    Exit;
  B1727:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 5;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(D.Frame^+16)] := v4;
    begin D.Step(1738); goto B1738 end;
  B1738:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2143); goto B2143 end else begin D.Step(1745); goto B1745 end;
  B1745:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(2047); goto B2047 end else begin D.Step(1754); goto B1754 end;
  B1754:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+12);
    v4 := D.Token(8,9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1766;
    D.Invoke(D.Target(8),8);
    Exit;
  B1766:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+14);
    v4 := D.Token(8,9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1778;
    D.Invoke(D.Target(8),8);
    Exit;
  B1778:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1836); goto B1836 end else begin D.Step(1782); goto B1782 end;
  B1782:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1836); goto B1836 end else begin D.Step(1786); goto B1786 end;
  B1786:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(2134); goto B2134 end else begin D.Step(1792); goto B1792 end;
  B1792:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 1796;
    D.Enter(18,D.Frame^);
    Exit;
  B1796:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 1800;
    D.Enter(18,D.Frame^);
    Exit;
  B1800:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) - (v7));
    if (v8<0) or (v8>31) then D.Trap('range');
    D.Store(v8);
    if (v5<0) or (v5>31) then D.Trap('range');
    v9 := LongInt(Int64(v8) - (v5));
    v10 := Ord(v9 >= 0);
    v11 := LongInt(RorDWord(Cardinal(v10),1 and 31));
    v12 := SarLongInt(v11,v9 and 31);
    v13 := D.Take();
    v14 := LongInt(Int64(31) - (v13));
    v15 := LongInt(RorDWord(Cardinal(v12),v14 and 31));
    v16 := v2 or (v15);
    D.Words[D.Check(Int64(v1)+2)] := v16;
    begin D.Step(2134); goto B2134 end;
  B1836:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1852); goto B1852 end else begin D.Step(1840); goto B1840 end;
  B1840:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 1844;
    D.Enter(18,D.Frame^);
    Exit;
  B1844:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v3);
    PC := 1852;
    D.Invoke(D.Target(7),4);
    Exit;
  B1852:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1887); goto B1887 end else begin D.Step(1855); goto B1855 end;
  B1855:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+12);
    v4 := D.Token(8,9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1867;
    D.Invoke(D.Target(8),7);
    Exit;
  B1867:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 1871;
    D.Enter(16,D.Frame^);
    Exit;
  B1871:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 1876;
    D.Invoke(D.Target(7),5);
    Exit;
  B1876:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    PC := 1882;
    D.Invoke(D.Target(7),4);
    Exit;
  B1882:
    D.ResultWord(199);
    PC := 1887;
    D.Invoke(D.Target(7),3);
    Exit;
  B1887:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(1932); goto B1932 end else begin D.Step(1890); goto B1890 end;
  B1890:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+14);
    v4 := D.Token(8,9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1902;
    D.Invoke(D.Target(8),7);
    Exit;
  B1902:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 1906;
    D.Enter(16,D.Frame^);
    Exit;
  B1906:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 1911;
    D.Invoke(D.Target(7),5);
    Exit;
  B1911:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    PC := 1917;
    D.Invoke(D.Target(7),4);
    Exit;
  B1917:
    D.ResultWord(199);
    PC := 1922;
    D.Invoke(D.Target(7),3);
    Exit;
  B1922:
    D.ResultWord(181);
    PC := 1927;
    D.Invoke(D.Target(7),3);
    Exit;
  B1927:
    D.ResultWord(232);
    PC := 1932;
    D.Invoke(D.Target(7),3);
    Exit;
  B1932:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1950); goto B1950 end else begin D.Step(1936); goto B1936 end;
  B1936:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 1940;
    D.Enter(18,D.Frame^);
    Exit;
  B1940:
    v1 := D.Check(D.Frame^+13);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    PC := 1948;
    D.Invoke(D.Target(7),4);
    Exit;
  B1948:
    begin D.Step(1958); goto B1958 end;
  B1950:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(1958); goto B1958 end else begin D.Step(1953); goto B1953 end;
  B1953:
    D.ResultWord(240);
    PC := 1958;
    D.Invoke(D.Target(7),3);
    Exit;
  B1958:
    D.ResultWord(137);
    PC := 1963;
    D.Invoke(D.Target(7),3);
    Exit;
  B1963:
    D.ResultWord(181);
    PC := 1968;
    D.Invoke(D.Target(7),3);
    Exit;
  B1968:
    D.ResultWord(0);
    PC := 1972;
    D.Invoke(D.Target(7),3);
    Exit;
  B1972:
    D.ResultWord(163);
    PC := 1977;
    D.Invoke(D.Target(7),3);
    Exit;
  B1977:
    D.ResultWord(1);
    PC := 1981;
    D.Invoke(D.Target(7),3);
    Exit;
  B1981:
    D.ResultWord(143);
    PC := 1986;
    D.Invoke(D.Target(7),3);
    Exit;
  B1986:
    D.ResultWord(240);
    PC := 1991;
    D.Invoke(D.Target(7),3);
    Exit;
  B1991:
    D.ResultWord(141);
    PC := 1996;
    D.Invoke(D.Target(7),3);
    Exit;
  B1996:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2009); goto B2009 end else begin D.Step(2000); goto B2000 end;
  B2000:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(31) - (v1));
    D.ResultWord(v2);
    PC := 2007;
    D.Invoke(D.Target(7),4);
    Exit;
  B2007:
    begin D.Step(2024); goto B2024 end;
  B2009:
    D.ResultWord(31);
    PC := 2014;
    D.Invoke(D.Target(7),4);
    Exit;
  B2014:
    D.ResultWord(233);
    PC := 2019;
    D.Invoke(D.Target(7),3);
    Exit;
  B2019:
    D.ResultWord(137);
    PC := 2024;
    D.Invoke(D.Target(7),3);
    Exit;
  B2024:
    D.ResultWord(143);
    PC := 2029;
    D.Invoke(D.Target(7),3);
    Exit;
  B2029:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(2040); goto B2040 end else begin D.Step(2035); goto B2035 end;
  B2035:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 11;
    begin D.Step(2134); goto B2134 end;
  B2040:
    D.ResultWord(168);
    PC := 2045;
    D.Invoke(D.Target(7),3);
    Exit;
  B2045:
    begin D.Step(2134); goto B2134 end;
  B2047:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Token(8,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2057;
    D.Invoke(D.Target(8),6);
    Exit;
  B2057:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2095); goto B2095 end else begin D.Step(2061); goto B2061 end;
  B2061:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2069); goto B2069 end end else begin D.Step(2066); goto B2066 end;
  B2066:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(2069); goto B2069 end;
  B2069:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2084); goto B2084 end else begin D.Step(2071); goto B2071 end;
  B2071:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Pool()+25;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2084;
    D.Invoke(D.Target(8),1);
    Exit;
  B2084:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    if Cardinal(v5)>31 then D.Trap('set element');
    v6 := LongInt(Cardinal(1) shl v5);
    v7 := v2 or (v6);
    D.Words[D.Check(Int64(v1)+2)] := v7;
    begin D.Step(2134); goto B2134 end;
  B2095:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2121); goto B2121 end else begin D.Step(2100); goto B2100 end;
  B2100:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2103;
    D.Enter(14,D.Frame^);
    Exit;
  B2103:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(2114); goto B2114 end else begin D.Step(2109); goto B2109 end;
  B2109:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 11;
    begin D.Step(2134); goto B2134 end;
  B2114:
    D.ResultWord(168);
    PC := 2119;
    D.Invoke(D.Target(7),3);
    Exit;
  B2119:
    begin D.Step(2134); goto B2134 end;
  B2121:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2134;
    D.Invoke(D.Target(8),1);
    Exit;
  B2134:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+16)] := v2;
    begin D.Step(1738); goto B1738 end;
  B2143:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(2163); goto B2163 end else begin D.Step(2147); goto B2147 end;
  B2147:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(2163); goto B2163 end else begin D.Step(2153); goto B2153 end;
  B2153:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 2158;
    D.Invoke(D.Target(7),4);
    Exit;
  B2158:
    D.ResultWord(168);
    PC := 2163;
    D.Invoke(D.Target(7),3);
    Exit;
  B2163:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2164, B2188, B2198, B2201, B2209, B2214, B2220, B2223, B2225, B2242, B2247, B2250, B2256, B2258, B2275, B2277, B2287, B2297, B2300, B2307, B2312, B2318, B2321, B2323, B2336, B2341, B2344, B2350, B2352, B2373, B2375, B2384, B2394, B2397, B2407, B2410, B2423, B2426, B2439, B2444, B2450, B2453, B2455, B2460, B2464, B2466, B2478, B2489, B2491;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2164: goto B2164;
      2188: goto B2188;
      2198: goto B2198;
      2201: goto B2201;
      2209: goto B2209;
      2214: goto B2214;
      2220: goto B2220;
      2223: goto B2223;
      2225: goto B2225;
      2242: goto B2242;
      2247: goto B2247;
      2250: goto B2250;
      2256: goto B2256;
      2258: goto B2258;
      2275: goto B2275;
      2277: goto B2277;
      2287: goto B2287;
      2297: goto B2297;
      2300: goto B2300;
      2307: goto B2307;
      2312: goto B2312;
      2318: goto B2318;
      2321: goto B2321;
      2323: goto B2323;
      2336: goto B2336;
      2341: goto B2341;
      2344: goto B2344;
      2350: goto B2350;
      2352: goto B2352;
      2373: goto B2373;
      2375: goto B2375;
      2384: goto B2384;
      2394: goto B2394;
      2397: goto B2397;
      2407: goto B2407;
      2410: goto B2410;
      2423: goto B2423;
      2426: goto B2426;
      2439: goto B2439;
      2444: goto B2444;
      2450: goto B2450;
      2453: goto B2453;
      2455: goto B2455;
      2460: goto B2460;
      2464: goto B2464;
      2466: goto B2466;
      2478: goto B2478;
      2489: goto B2489;
      2491: goto B2491;
    else D.Trap('invalid continuation') end;
  B2164:
    D.Reserve(14);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := Ord(v9 = 21);
    if v10=0 then begin D.Step(2277); goto B2277 end else begin D.Step(2188); goto B2188 end;
  B2188:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2198;
    D.Invoke(D.Target(8),14);
    Exit;
  B2198:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 2201;
    D.Enter(15,D.Frame^);
    Exit;
  B2201:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 32);
    if v2=0 then begin D.Step(2242); goto B2242 end else begin D.Step(2209); goto B2209 end;
  B2209:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2275); goto B2275 end else begin D.Step(2214); goto B2214 end;
  B2214:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2220;
    D.Invoke(D.Target(8),9);
    Exit;
  B2220:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2225); goto B2225 end else begin D.Step(2223); goto B2223 end;
  B2223:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2225:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(D.Frame^+13);
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.BitTransfer(False);
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Check(D.Frame^+8);
    v8 := D.Words[D.Check(D.Frame^+11)];
    Inc(D.Words[D.Check(v7)],v8);
    begin D.Step(2209); goto B2209 end;
  B2242:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2275); goto B2275 end else begin D.Step(2247); goto B2247 end;
  B2247:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2250;
    D.Enter(11,D.Frame^);
    Exit;
  B2250:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(2258); goto B2258 end else begin D.Step(2256); goto B2256 end;
  B2256:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2258:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.BitTransfer(False);
    v7 := D.Words[D.Check(D.Frame^+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Check(D.Frame^+8);
    v10 := D.Words[D.Check(D.Frame^+11)];
    Inc(D.Words[D.Check(v9)],v10);
    begin D.Step(2242); goto B2242 end;
  B2275:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2277:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 16);
    if v4=0 then begin D.Step(2375); goto B2375 end else begin D.Step(2287); goto B2287 end;
  B2287:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2297;
    D.Invoke(D.Target(8),13);
    Exit;
  B2297:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 2300;
    D.Enter(15,D.Frame^);
    Exit;
  B2300:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2336); goto B2336 end else begin D.Step(2307); goto B2307 end;
  B2307:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2373); goto B2373 end else begin D.Step(2312); goto B2312 end;
  B2312:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2318;
    D.Invoke(D.Target(8),9);
    Exit;
  B2318:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2323); goto B2323 end else begin D.Step(2321); goto B2321 end;
  B2321:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2323:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(2307); goto B2307 end;
  B2336:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2373); goto B2373 end else begin D.Step(2341); goto B2341 end;
  B2341:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2344;
    D.Enter(11,D.Frame^);
    Exit;
  B2344:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(2352); goto B2352 end else begin D.Step(2350); goto B2350 end;
  B2350:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2352:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := LongInt(Cardinal(v6) shl (5 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.BitTransfer(False);
    v8 := D.Words[D.Check(D.Frame^+7)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Check(D.Frame^+8);
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := LongInt(Cardinal(v11) shl (5 and 31));
    Inc(D.Words[D.Check(v10)],v12);
    begin D.Step(2336); goto B2336 end;
  B2373:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2375:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 15);
    if v4=0 then begin D.Step(2491); goto B2491 end else begin D.Step(2384); goto B2384 end;
  B2384:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Check(D.Frame^+14);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2394;
    D.Invoke(D.Target(8),11);
    Exit;
  B2394:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 2397;
    D.Enter(15,D.Frame^);
    Exit;
  B2397:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Check(D.Frame^+16);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2407;
    D.Invoke(D.Target(8),12);
    Exit;
  B2407:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 2410;
    D.Enter(15,D.Frame^);
    Exit;
  B2410:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Check(Int64(v3)+32);
    v5 := SarLongInt(v4,5 and 31);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v5 > v7);
    if v8=0 then begin D.Step(2426); goto B2426 end else begin D.Step(2423); goto B2423 end;
  B2423:
    D.Trap('TRAP 72');
    Exit;
  B2426:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) - (1));
    D.ForwardWords(v3,v4,v7);
    begin D.Step(2439); goto B2439 end;
  B2439:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2489); goto B2489 end else begin D.Step(2444); goto B2444 end;
  B2444:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2450;
    D.Invoke(D.Target(8),9);
    Exit;
  B2450:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2455); goto B2455 end else begin D.Step(2453); goto B2453 end;
  B2453:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2455:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2464); goto B2464 end end else begin D.Step(2460); goto B2460 end;
  B2460:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(2464); goto B2464 end;
  B2464:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2478); goto B2478 end else begin D.Step(2466); goto B2466 end;
  B2466:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+25;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2478;
    D.Invoke(D.Target(8),1);
    Exit;
  B2478:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Check(v1);
    if Cardinal(v4)>31 then D.Trap('set element');
    D.Words[v5] := D.Words[v5] or (1 shl v4);
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(2439); goto B2439 end;
  B2489:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2491:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2493, B2534, B2537, B2549, B2554, B2567, B2572, B2581, B2585, B2586, B2591, B2593, B2605, B2607, B2622, B2627, B2629, B2640, B2668, B2681, B2684, B2686, B2693, B2699, B2706, B2711, B2715, B2727, B2733, B2745, B2750, B2756, B2762, B2768, B2775, B2780, B2784, B2796, B2802, B2814, B2819, B2825, B2831, B2837, B2844, B2849, B2853, B2866, B2872, B2884, B2888, B2893, B2899, B2905, B2912, B2917, B2921, B2928, B2930, B2935, B2939, B2944, B2950, B2961, B2967, B2974, B2977, B2984, B2990, B2994, B2999, B3002, B3014, B3019, B3026, B3030, B3036, B3038, B3044, B3046, B3053, B3058, B3060, B3066, B3069, B3076, B3081, B3083, B3084, B3087, B3096, B3102, B3114, B3121, B3125, B3131;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2493: goto B2493;
      2534: goto B2534;
      2537: goto B2537;
      2549: goto B2549;
      2554: goto B2554;
      2567: goto B2567;
      2572: goto B2572;
      2581: goto B2581;
      2585: goto B2585;
      2586: goto B2586;
      2591: goto B2591;
      2593: goto B2593;
      2605: goto B2605;
      2607: goto B2607;
      2622: goto B2622;
      2627: goto B2627;
      2629: goto B2629;
      2640: goto B2640;
      2668: goto B2668;
      2681: goto B2681;
      2684: goto B2684;
      2686: goto B2686;
      2693: goto B2693;
      2699: goto B2699;
      2706: goto B2706;
      2711: goto B2711;
      2715: goto B2715;
      2727: goto B2727;
      2733: goto B2733;
      2745: goto B2745;
      2750: goto B2750;
      2756: goto B2756;
      2762: goto B2762;
      2768: goto B2768;
      2775: goto B2775;
      2780: goto B2780;
      2784: goto B2784;
      2796: goto B2796;
      2802: goto B2802;
      2814: goto B2814;
      2819: goto B2819;
      2825: goto B2825;
      2831: goto B2831;
      2837: goto B2837;
      2844: goto B2844;
      2849: goto B2849;
      2853: goto B2853;
      2866: goto B2866;
      2872: goto B2872;
      2884: goto B2884;
      2888: goto B2888;
      2893: goto B2893;
      2899: goto B2899;
      2905: goto B2905;
      2912: goto B2912;
      2917: goto B2917;
      2921: goto B2921;
      2928: goto B2928;
      2930: goto B2930;
      2935: goto B2935;
      2939: goto B2939;
      2944: goto B2944;
      2950: goto B2950;
      2961: goto B2961;
      2967: goto B2967;
      2974: goto B2974;
      2977: goto B2977;
      2984: goto B2984;
      2990: goto B2990;
      2994: goto B2994;
      2999: goto B2999;
      3002: goto B3002;
      3014: goto B3014;
      3019: goto B3019;
      3026: goto B3026;
      3030: goto B3030;
      3036: goto B3036;
      3038: goto B3038;
      3044: goto B3044;
      3046: goto B3046;
      3053: goto B3053;
      3058: goto B3058;
      3060: goto B3060;
      3066: goto B3066;
      3069: goto B3069;
      3076: goto B3076;
      3081: goto B3081;
      3083: goto B3083;
      3084: goto B3084;
      3087: goto B3087;
      3096: goto B3096;
      3102: goto B3102;
      3114: goto B3114;
      3121: goto B3121;
      3125: goto B3125;
      3131: goto B3131;
    else D.Trap('invalid continuation') end;
  B2493:
    D.Reserve(18);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+87;
    D.Words[D.Check(D.Frame^+21)] := v3;
    v4 := D.Pool()+94;
    D.Words[D.Check(D.Frame^+20)] := v4;
    v5 := D.Pool()+101;
    D.Words[D.Check(D.Frame^+19)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+18)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Check(D.Frame^+12);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 2534;
    D.Invoke(D.Target(8),13);
    Exit;
  B2534:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2549); goto B2549 end else begin D.Step(2537); goto B2537 end;
  B2537:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+71;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2549;
    D.Invoke(D.Target(8),1);
    Exit;
  B2549:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2567); goto B2567 end else begin D.Step(2554); goto B2554 end;
  B2554:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    D.ReturnFrame();
    Exit;
  B2567:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2586); goto B2586 end else begin D.Step(2572); goto B2572 end;
  B2572:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 15);
    if v4=0 then begin D.Step(2586); goto B2586 end else begin D.Step(2581); goto B2581 end;
  B2581:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2585;
    D.Enter(17,D.Frame^);
    Exit;
  B2585:
    D.ReturnFrame();
    Exit;
  B2586:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 2591;
    D.Invoke(D.Target(8),3);
    Exit;
  B2591:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2593;
    D.Enter(5,D.Frame^);
    Exit;
  B2593:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Global(7)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Int64(v3) + (v4));
    v7 := D.Check(D.Frame^+12);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2605;
    D.Enter(19,D.Frame^);
    Exit;
  B2605:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2622); goto B2622 end else begin D.Step(2607); goto B2607 end;
  B2607:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Cardinal(v5) shl (5 and 31));
    D.Words[D.Check(Int64(v4)+3)] := v6;
    D.ReturnFrame();
    Exit;
  B2622:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 2627;
    D.Invoke(D.Target(8),4);
    Exit;
  B2627:
    D.ResultWord(6);
    PC := 2629;
    D.Enter(1,D.Frame^);
    Exit;
  B2629:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 2640;
    D.Invoke(D.Target(8),15);
    Exit;
  B2640:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Global(10)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    D.ForwardWords(v1,v7,4);
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+6)];
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+5)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := Ord(v12 = 21);
    if v13=0 then begin D.Step(2950); goto B2950 end else begin D.Step(2668); goto B2668 end;
  B2668:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Check(D.Frame^+14);
    v5 := D.Token(8,14);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2681;
    D.Invoke(D.Target(8),8);
    Exit;
  B2681:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 2684;
    D.Enter(15,D.Frame^);
    Exit;
  B2684:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2686;
    D.Enter(10,D.Frame^);
    Exit;
  B2686:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2756); goto B2756 end else begin D.Step(2693); goto B2693 end;
  B2693:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 3302; Exit end else begin D.Step(2699); goto B2699 end;
  B2699:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2711); goto B2711 end else begin D.Step(2706); goto B2706 end;
  B2706:
    D.ResultWord(181);
    PC := 2711;
    D.Invoke(D.Target(7),3);
    Exit;
  B2711:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 2715;
    D.Invoke(D.Target(7),4);
    Exit;
  B2715:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+16);
    v4 := D.Token(8,9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2727;
    D.Invoke(D.Target(8),7);
    Exit;
  B2727:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(2745); goto B2745 end else begin D.Step(2733); goto B2733 end;
  B2733:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2745;
    D.Invoke(D.Target(8),1);
    Exit;
  B2745:
    D.ResultWord(80);
    PC := 2750;
    D.Invoke(D.Target(7),3);
    Exit;
  B2750:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2693); goto B2693 end;
  B2756:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(2825); goto B2825 end else begin D.Step(2762); goto B2762 end;
  B2762:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 3302; Exit end else begin D.Step(2768); goto B2768 end;
  B2768:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2780); goto B2780 end else begin D.Step(2775); goto B2775 end;
  B2775:
    D.ResultWord(181);
    PC := 2780;
    D.Invoke(D.Target(7),3);
    Exit;
  B2780:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 2784;
    D.Invoke(D.Target(7),4);
    Exit;
  B2784:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+16);
    v4 := D.Token(8,9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2796;
    D.Invoke(D.Target(8),7);
    Exit;
  B2796:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(2814); goto B2814 end else begin D.Step(2802); goto B2802 end;
  B2802:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2814;
    D.Invoke(D.Target(8),1);
    Exit;
  B2814:
    D.ResultWord(81);
    PC := 2819;
    D.Invoke(D.Target(7),3);
    Exit;
  B2819:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2762); goto B2762 end;
  B2825:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 < 32);
    if v2=0 then begin D.Step(2899); goto B2899 end else begin D.Step(2831); goto B2831 end;
  B2831:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 3302; Exit end else begin D.Step(2837); goto B2837 end;
  B2837:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2849); goto B2849 end else begin D.Step(2844); goto B2844 end;
  B2844:
    D.ResultWord(181);
    PC := 2849;
    D.Invoke(D.Target(7),3);
    Exit;
  B2849:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 2853;
    D.Invoke(D.Target(7),4);
    Exit;
  B2853:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+15)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(D.Frame^+16);
    v5 := D.Token(8,9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2866;
    D.Invoke(D.Target(8),7);
    Exit;
  B2866:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(2884); goto B2884 end else begin D.Step(2872); goto B2872 end;
  B2872:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2884;
    D.Invoke(D.Target(8),1);
    Exit;
  B2884:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 2888;
    D.Invoke(D.Target(7),4);
    Exit;
  B2888:
    D.ResultWord(237);
    PC := 2893;
    D.Invoke(D.Target(7),3);
    Exit;
  B2893:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2831); goto B2831 end;
  B2899:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 3302; Exit end else begin D.Step(2905); goto B2905 end;
  B2905:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2917); goto B2917 end else begin D.Step(2912); goto B2912 end;
  B2912:
    D.ResultWord(181);
    PC := 2917;
    D.Invoke(D.Target(7),3);
    Exit;
  B2917:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 2921;
    D.Invoke(D.Target(7),4);
    Exit;
  B2921:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+15)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2928;
    D.Enter(11,D.Frame^);
    Exit;
  B2928:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 2930;
    D.Enter(13,D.Frame^);
    Exit;
  B2930:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 2935;
    D.Invoke(D.Target(7),5);
    Exit;
  B2935:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 2939;
    D.Invoke(D.Target(7),4);
    Exit;
  B2939:
    D.ResultWord(238);
    PC := 2944;
    D.Invoke(D.Target(7),3);
    Exit;
  B2944:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2899); goto B2899 end;
  B2950:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 16);
    if v4=0 then begin PC := 3274; Exit end else begin D.Step(2961); goto B2961 end;
  B2961:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    PC := 2967;
    D.Enter(9,D.Frame^);
    Exit;
  B2967:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (31);
    if v3=0 then begin D.Step(2977); goto B2977 end else begin D.Step(2974); goto B2974 end;
  B2974:
    D.Trap('TRAP 72');
    Exit;
  B2977:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := SarLongInt(v2,5 and 31);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(2984); goto B2984 end;
  B2984:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 3256; Exit end else begin D.Step(2990); goto B2990 end;
  B2990:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2994;
    D.Invoke(D.Target(8),5);
    Exit;
  B2994:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 2999;
    D.Invoke(D.Target(8),13);
    Exit;
  B2999:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(3014); goto B3014 end else begin D.Step(3002); goto B3002 end;
  B3002:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+79;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3014;
    D.Invoke(D.Target(8),1);
    Exit;
  B3014:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin PC := 3155; Exit end else begin D.Step(3019); goto B3019 end;
  B3019:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=6));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(3083); goto B3083 end else begin D.Step(3026); goto B3026 end;
  B3026:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3030:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 3036;
    D.Invoke(D.Target(7),7);
    Exit;
  B3036:
    begin D.Step(3087); goto B3087 end;
  B3038:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 3044;
    D.Invoke(D.Target(7),10);
    Exit;
  B3044:
    begin D.Step(3087); goto B3087 end;
  B3046:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3058); goto B3058 end end else begin D.Step(3053); goto B3053 end;
  B3053:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 > 15);
    D.ResultWord(v4);
    begin D.Step(3058); goto B3058 end;
  B3058:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3069); goto B3069 end else begin D.Step(3060); goto B3060 end;
  B3060:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 3066;
    D.Invoke(D.Target(7),5);
    Exit;
  B3066:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(3069); goto B3069 end;
  B3069:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(3087); goto B3087 end else begin D.Step(3076); goto B3076 end;
  B3076:
    D.ResultWord(181);
    PC := 3081;
    D.Invoke(D.Target(7),3);
    Exit;
  B3081:
    begin D.Step(3087); goto B3087 end;
  B3083:
    v1 := D.Argument();
    begin D.Step(3084); goto B3084 end;
  B3084:
    D.Trap('TRAP 69');
    Exit;
  B3087:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+16);
    v3 := D.Token(8,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3096;
    D.Invoke(D.Target(8),7);
    Exit;
  B3096:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(3114); goto B3114 end else begin D.Step(3102); goto B3102 end;
  B3102:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3114;
    D.Invoke(D.Target(8),1);
    Exit;
  B3114:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=6));
    D.ResultWord(v2);
    if v3=0 then begin PC := 3149; Exit end else begin D.Step(3121); goto B3121 end;
  B3121:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3125:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 3131;
    D.Invoke(D.Target(7),8);
    Exit;
  B3131:
    begin PC := 3245; Exit end;
  end;
  procedure Routine20_1;
  label B3133, B3139, B3141, B3147, B3149, B3150, B3153, B3155, B3162, B3166, B3172, B3174, B3180, B3182, B3188, B3198, B3203, B3205, B3206, B3209, B3218, B3224, B3236, B3240, B3245, B3256, B3261, B3273, B3274, B3283, B3285, B3289, B3290, B3302;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3133: goto B3133;
      3139: goto B3139;
      3141: goto B3141;
      3147: goto B3147;
      3149: goto B3149;
      3150: goto B3150;
      3153: goto B3153;
      3155: goto B3155;
      3162: goto B3162;
      3166: goto B3166;
      3172: goto B3172;
      3174: goto B3174;
      3180: goto B3180;
      3182: goto B3182;
      3188: goto B3188;
      3198: goto B3198;
      3203: goto B3203;
      3205: goto B3205;
      3206: goto B3206;
      3209: goto B3209;
      3218: goto B3218;
      3224: goto B3224;
      3236: goto B3236;
      3240: goto B3240;
      3245: goto B3245;
      3256: goto B3256;
      3261: goto B3261;
      3273: goto B3273;
      3274: goto B3274;
      3283: goto B3283;
      3285: goto B3285;
      3289: goto B3289;
      3290: goto B3290;
      3302: goto B3302;
    else D.Trap('invalid continuation') end;
  B3133:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 3139;
    D.Invoke(D.Target(7),11);
    Exit;
  B3139:
    begin D.Step(3245); goto B3245 end;
  B3141:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 3147;
    D.Invoke(D.Target(7),12);
    Exit;
  B3147:
    begin D.Step(3245); goto B3245 end;
  B3149:
    v1 := D.Argument();
    begin D.Step(3150); goto B3150 end;
  B3150:
    D.Trap('TRAP 69');
    Exit;
  B3153:
    begin D.Step(3245); goto B3245 end;
  B3155:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=6));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(3205); goto B3205 end else begin D.Step(3162); goto B3162 end;
  B3162:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3166:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 3172;
    D.Invoke(D.Target(7),22);
    Exit;
  B3172:
    begin D.Step(3209); goto B3209 end;
  B3174:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 3180;
    D.Invoke(D.Target(7),23);
    Exit;
  B3180:
    begin D.Step(3209); goto B3209 end;
  B3182:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 3188;
    D.Invoke(D.Target(7),5);
    Exit;
  B3188:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(3209); goto B3209 end else begin D.Step(3198); goto B3198 end;
  B3198:
    D.ResultWord(181);
    PC := 3203;
    D.Invoke(D.Target(7),3);
    Exit;
  B3203:
    begin D.Step(3209); goto B3209 end;
  B3205:
    v1 := D.Argument();
    begin D.Step(3206); goto B3206 end;
  B3206:
    D.Trap('TRAP 69');
    Exit;
  B3209:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+16);
    v3 := D.Token(8,10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3218;
    D.Invoke(D.Target(8),7);
    Exit;
  B3218:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(3236); goto B3236 end else begin D.Step(3224); goto B3224 end;
  B3224:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3236;
    D.Invoke(D.Target(8),1);
    Exit;
  B3236:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 3240;
    D.Invoke(D.Target(7),4);
    Exit;
  B3240:
    D.ResultWord(192);
    PC := 3245;
    D.Invoke(D.Target(7),3);
    Exit;
  B3245:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+15)];
    Inc(D.Words[D.Check(v3)],v4);
    begin PC := 2984; Exit end;
  B3256:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(3302); goto B3302 end else begin D.Step(3261); goto B3261 end;
  B3261:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3273;
    D.Invoke(D.Target(8),1);
    Exit;
  B3273:
    D.ReturnFrame();
    Exit;
  B3274:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 15);
    if v4=0 then begin D.Step(3290); goto B3290 end else begin D.Step(3283); goto B3283 end;
  B3283:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3285;
    D.Enter(10,D.Frame^);
    Exit;
  B3285:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3289:
    D.ReturnFrame();
    Exit;
  B3290:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3302;
    D.Invoke(D.Target(8),1);
    Exit;
  B3302:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B3303, B3309, B3317, B3323;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3303: goto B3303;
      3309: goto B3309;
      3317: goto B3317;
      3323: goto B3323;
    else D.Trap('invalid continuation') end;
  B3303:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(3323); goto B3323 end end else begin D.Step(3309); goto B3309 end;
  B3309:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 17);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3323); goto B3323 end end else begin D.Step(3317); goto B3317 end;
  B3317:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 22);
    D.ResultWord(v3);
    begin D.Step(3323); goto B3323 end;
  B3323:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B3324, B3345, B3351, B3356, B3358, B3370, B3376, B3381, B3383, B3395, B3400, B3405, B3410;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3324: goto B3324;
      3345: goto B3345;
      3351: goto B3351;
      3356: goto B3356;
      3358: goto B3358;
      3370: goto B3370;
      3376: goto B3376;
      3381: goto B3381;
      3383: goto B3383;
      3395: goto B3395;
      3400: goto B3400;
      3405: goto B3405;
      3410: goto B3410;
    else D.Trap('invalid continuation') end;
  B3324:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(11)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Global(12)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := LongInt(Cardinal(v5) shl (2 and 31));
    v8 := LongInt(Int64(v3) + (v7));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := Ord(v9 > 1);
    if v10<>0 then begin D.ResultWord(1); begin D.Step(3356); goto B3356 end end else begin D.Step(3345); goto B3345 end;
  B3345:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3356); goto B3356 end end else begin D.Step(3351); goto B3351 end;
  B3351:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 > 255);
    D.ResultWord(v3);
    begin D.Step(3356); goto B3356 end;
  B3356:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3370); goto B3370 end else begin D.Step(3358); goto B3358 end;
  B3358:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3370;
    D.Invoke(D.Target(8),1);
    Exit;
  B3370:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3381); goto B3381 end end else begin D.Step(3376); goto B3376 end;
  B3376:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 255);
    D.ResultWord(v3);
    begin D.Step(3381); goto B3381 end;
  B3381:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3395); goto B3395 end else begin D.Step(3383); goto B3383 end;
  B3383:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+108;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3395;
    D.Invoke(D.Target(8),1);
    Exit;
  B3395:
    D.ResultWord(235);
    PC := 3400;
    D.Invoke(D.Target(7),3);
    Exit;
  B3400:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 3405;
    D.Invoke(D.Target(7),2);
    Exit;
  B3405:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 3410;
    D.Invoke(D.Target(7),2);
    Exit;
  B3410:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 11;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B3414, B3429, B3441, B3448, B3462, B3469, B3483, B3490, B3494, B3495, B3507;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3414: goto B3414;
      3429: goto B3429;
      3441: goto B3441;
      3448: goto B3448;
      3462: goto B3462;
      3469: goto B3469;
      3483: goto B3483;
      3490: goto B3490;
      3494: goto B3494;
      3495: goto B3495;
      3507: goto B3507;
    else D.Trap('invalid continuation') end;
  B3414:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(3441); goto B3441 end else begin D.Step(3429); goto B3429 end;
  B3429:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3441;
    D.Invoke(D.Target(8),1);
    Exit;
  B3441:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(3462); goto B3462 end else begin D.Step(3448); goto B3448 end;
  B3448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Global(10)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    D.ForwardWords(v1,v7,4);
    D.ReturnFrame();
    Exit;
  B3462:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(3483); goto B3483 end else begin D.Step(3469); goto B3469 end;
  B3469:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Global(10)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    D.ForwardWords(v1,v7,4);
    D.ReturnFrame();
    Exit;
  B3483:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(3495); goto B3495 end else begin D.Step(3490); goto B3490 end;
  B3490:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3494;
    D.Enter(22,D.Frame^);
    Exit;
  B3494:
    D.ReturnFrame();
    Exit;
  B3495:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3507;
    D.Invoke(D.Target(8),1);
    Exit;
  B3507:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B3508, B3518, B3527, B3531, B3540, B3544, B3547, B3554, B3556, B3563, B3567, B3571, B3583, B3587;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3508: goto B3508;
      3518: goto B3518;
      3527: goto B3527;
      3531: goto B3531;
      3540: goto B3540;
      3544: goto B3544;
      3547: goto B3547;
      3554: goto B3554;
      3556: goto B3556;
      3563: goto B3563;
      3567: goto B3567;
      3571: goto B3571;
      3583: goto B3583;
      3587: goto B3587;
    else D.Trap('invalid continuation') end;
  B3508:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.ResultWord(v2);
    PC := 3518;
    D.Invoke(D.Target(8),3);
    Exit;
  B3518:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3527;
    D.Invoke(D.Target(8),9);
    Exit;
  B3527:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3583); goto B3583 end else begin D.Step(3531); goto B3531 end;
  B3531:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3540;
    D.Invoke(D.Target(8),11);
    Exit;
  B3540:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3583); goto B3583 end else begin D.Step(3544); goto B3544 end;
  B3544:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3556); goto B3556 end else begin D.Step(3547); goto B3547 end;
  B3547:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3554;
    D.Invoke(D.Target(8),14);
    Exit;
  B3554:
    begin D.Step(3567); goto B3567 end;
  B3556:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3563;
    D.Invoke(D.Target(8),13);
    Exit;
  B3563:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Cardinal(v1) shl (5 and 31));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(3567); goto B3567 end;
  B3567:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3583); goto B3583 end else begin D.Step(3571); goto B3571 end;
  B3571:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v6) * (v7));
    Inc(D.Words[D.Check(v3)],v8);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3583:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 3587;
    D.Invoke(D.Target(8),4);
    Exit;
  B3587:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B3589, B3613, B3615, B3616, B3619, B3623, B3637, B3639, B3651, B3655, B3667, B3671, B3676, B3680, B3692, B3697, B3702, B3704, B3708, B3714, B3716, B3729, B3734, B3736, B3741, B3745, B3757, B3761, B3766, B3778, B3783, B3785, B3798, B3801, B3811, B3813, B3823, B3827, B3831, B3841, B3844, B3849, B3854, B3858, B3863, B3864, B3870, B3875, B3876, B3882, B3887, B3888, B3889, B3892, B3893, B3903, B3906, B3912, B3917, B3922, B3927, B3934, B3940, B3945, B3946, B3952, B3958, B3963, B3967, B3972, B3977, B3982, B3987, B3988, B3994, B4000, B4005, B4006, B4010, B4015, B4019, B4024, B4029, B4034, B4039, B4040, B4044, B4049, B4050, B4051, B4054, B4055, B4060, B4064, B4074, B4077;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3589: goto B3589;
      3613: goto B3613;
      3615: goto B3615;
      3616: goto B3616;
      3619: goto B3619;
      3623: goto B3623;
      3637: goto B3637;
      3639: goto B3639;
      3651: goto B3651;
      3655: goto B3655;
      3667: goto B3667;
      3671: goto B3671;
      3676: goto B3676;
      3680: goto B3680;
      3692: goto B3692;
      3697: goto B3697;
      3702: goto B3702;
      3704: goto B3704;
      3708: goto B3708;
      3714: goto B3714;
      3716: goto B3716;
      3729: goto B3729;
      3734: goto B3734;
      3736: goto B3736;
      3741: goto B3741;
      3745: goto B3745;
      3757: goto B3757;
      3761: goto B3761;
      3766: goto B3766;
      3778: goto B3778;
      3783: goto B3783;
      3785: goto B3785;
      3798: goto B3798;
      3801: goto B3801;
      3811: goto B3811;
      3813: goto B3813;
      3823: goto B3823;
      3827: goto B3827;
      3831: goto B3831;
      3841: goto B3841;
      3844: goto B3844;
      3849: goto B3849;
      3854: goto B3854;
      3858: goto B3858;
      3863: goto B3863;
      3864: goto B3864;
      3870: goto B3870;
      3875: goto B3875;
      3876: goto B3876;
      3882: goto B3882;
      3887: goto B3887;
      3888: goto B3888;
      3889: goto B3889;
      3892: goto B3892;
      3893: goto B3893;
      3903: goto B3903;
      3906: goto B3906;
      3912: goto B3912;
      3917: goto B3917;
      3922: goto B3922;
      3927: goto B3927;
      3934: goto B3934;
      3940: goto B3940;
      3945: goto B3945;
      3946: goto B3946;
      3952: goto B3952;
      3958: goto B3958;
      3963: goto B3963;
      3967: goto B3967;
      3972: goto B3972;
      3977: goto B3977;
      3982: goto B3982;
      3987: goto B3987;
      3988: goto B3988;
      3994: goto B3994;
      4000: goto B4000;
      4005: goto B4005;
      4006: goto B4006;
      4010: goto B4010;
      4015: goto B4015;
      4019: goto B4019;
      4024: goto B4024;
      4029: goto B4029;
      4034: goto B4034;
      4039: goto B4039;
      4040: goto B4040;
      4044: goto B4044;
      4049: goto B4049;
      4050: goto B4050;
      4051: goto B4051;
      4054: goto B4054;
      4055: goto B4055;
      4060: goto B4060;
      4064: goto B4064;
      4074: goto B4074;
      4077: goto B4077;
    else D.Trap('invalid continuation') end;
  B3589:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+115;
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Pool()+120;
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Pool()+125;
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Pool()+130;
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v6);
    PC := 3613;
    D.Enter(25,v7);
    Exit;
  B3613:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3616); goto B3616 end else begin D.Step(3615); goto B3615 end;
  B3615:
    D.ReturnFrame();
    Exit;
  B3616:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3619;
    D.Enter(12,D.Frame^);
    Exit;
  B3619:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(3639); goto B3639 end else begin D.Step(3623); goto B3623 end;
  B3623:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Check(D.Frame^+5);
    v6 := D.Token(8,9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3637;
    D.Invoke(D.Target(8),7);
    Exit;
  B3637:
    begin D.Step(3651); goto B3651 end;
  B3639:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Check(D.Frame^+5);
    v5 := D.Token(8,9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3651;
    D.Invoke(D.Target(8),7);
    Exit;
  B3651:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 3655;
    D.Enter(16,D.Frame^);
    Exit;
  B3655:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Check(D.Frame^+7);
    v5 := D.Token(8,11);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3667;
    D.Invoke(D.Target(8),6);
    Exit;
  B3667:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3736); goto B3736 end else begin D.Step(3671); goto B3671 end;
  B3671:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 3676;
    D.Invoke(D.Target(7),5);
    Exit;
  B3676:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(3798); goto B3798 end else begin D.Step(3680); goto B3680 end;
  B3680:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Check(D.Frame^+9);
    v5 := D.Token(8,12);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3692;
    D.Invoke(D.Target(8),6);
    Exit;
  B3692:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(3704); goto B3704 end else begin D.Step(3697); goto B3697 end;
  B3697:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 3702;
    D.Invoke(D.Target(7),5);
    Exit;
  B3702:
    begin D.Step(3729); goto B3729 end;
  B3704:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3716); goto B3716 end else begin D.Step(3708); goto B3708 end;
  B3708:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    PC := 3714;
    D.Invoke(D.Target(7),4);
    Exit;
  B3714:
    begin D.Step(3729); goto B3729 end;
  B3716:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+12;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3729;
    D.Invoke(D.Target(8),1);
    Exit;
  B3729:
    D.ResultWord(199);
    PC := 3734;
    D.Invoke(D.Target(7),3);
    Exit;
  B3734:
    begin D.Step(3798); goto B3798 end;
  B3736:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(3785); goto B3785 end else begin D.Step(3741); goto B3741 end;
  B3741:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(3778); goto B3778 end else begin D.Step(3745); goto B3745 end;
  B3745:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Check(D.Frame^+9);
    v5 := D.Token(8,12);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3757;
    D.Invoke(D.Target(8),7);
    Exit;
  B3757:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 3761;
    D.Enter(16,D.Frame^);
    Exit;
  B3761:
    D.ResultWord(198);
    PC := 3766;
    D.Invoke(D.Target(7),3);
    Exit;
  B3766:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Check(D.Frame^+7);
    v5 := D.Token(8,11);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3778;
    D.Invoke(D.Target(8),7);
    Exit;
  B3778:
    D.ResultWord(137);
    PC := 3783;
    D.Invoke(D.Target(7),3);
    Exit;
  B3783:
    begin D.Step(3798); goto B3798 end;
  B3785:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+12;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3798;
    D.Invoke(D.Target(8),1);
    Exit;
  B3798:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3813); goto B3813 end else begin D.Step(3801); goto B3801 end;
  B3801:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+11);
    v4 := D.Token(8,14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3811;
    D.Invoke(D.Target(8),6);
    Exit;
  B3811:
    begin D.Step(3823); goto B3823 end;
  B3813:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+11);
    v4 := D.Token(8,13);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3823;
    D.Invoke(D.Target(8),6);
    Exit;
  B3823:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4055); goto B4055 end else begin D.Step(3827); goto B3827 end;
  B3827:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3893); goto B3893 end else begin D.Step(3831); goto B3831 end;
  B3831:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (6));
    v5 := Ord((v4>=0) and (v4<=4));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(3888); goto B3888 end else begin D.Step(3841); goto B3841 end;
  B3841:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3844:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(3854); goto B3854 end else begin D.Step(3849); goto B3849 end;
  B3849:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B3854:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 3858;
    D.Invoke(D.Target(7),4);
    Exit;
  B3858:
    D.ResultWord(234);
    PC := 3863;
    D.Invoke(D.Target(7),3);
    Exit;
  B3863:
    D.ReturnFrame();
    Exit;
  B3864:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    D.ResultWord(v2);
    PC := 3870;
    D.Invoke(D.Target(7),4);
    Exit;
  B3870:
    D.ResultWord(234);
    PC := 3875;
    D.Invoke(D.Target(7),3);
    Exit;
  B3875:
    D.ReturnFrame();
    Exit;
  B3876:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Cardinal(v1) shl (5 and 31));
    D.ResultWord(v2);
    PC := 3882;
    D.Invoke(D.Target(7),4);
    Exit;
  B3882:
    D.ResultWord(234);
    PC := 3887;
    D.Invoke(D.Target(7),3);
    Exit;
  B3887:
    D.ReturnFrame();
    Exit;
  B3888:
    v1 := D.Argument();
    begin D.Step(3889); goto B3889 end;
  B3889:
    D.Trap('TRAP 69');
    Exit;
  B3892:
    D.ReturnFrame();
    Exit;
  B3893:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (6));
    v5 := Ord((v4>=0) and (v4<=4));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(4050); goto B4050 end else begin D.Step(3903); goto B3903 end;
  B3903:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3906:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(3917); goto B3917 end else begin D.Step(3912); goto B3912 end;
  B3912:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B3917:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(3927); goto B3927 end else begin D.Step(3922); goto B3922 end;
  B3922:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 9;
    D.ReturnFrame();
    Exit;
  B3927:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (31);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3946); goto B3946 end else begin D.Step(3934); goto B3934 end;
  B3934:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 3940;
    D.Invoke(D.Target(7),4);
    Exit;
  B3940:
    D.ResultWord(234);
    PC := 3945;
    D.Invoke(D.Target(7),3);
    Exit;
  B3945:
    D.ReturnFrame();
    Exit;
  B3946:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3963); goto B3963 end else begin D.Step(3952); goto B3952 end;
  B3952:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := SarLongInt(v1,3 and 31);
    D.ResultWord(v2);
    PC := 3958;
    D.Invoke(D.Target(7),28);
    Exit;
  B3958:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 9;
    D.ReturnFrame();
    Exit;
  B3963:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 3967;
    D.Invoke(D.Target(7),4);
    Exit;
  B3967:
    D.ResultWord(138);
    PC := 3972;
    D.Invoke(D.Target(7),3);
    Exit;
  B3972:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 10;
    D.ReturnFrame();
    Exit;
  B3977:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(3988); goto B3988 end else begin D.Step(3982); goto B3982 end;
  B3982:
    D.ResultWord(136);
    PC := 3987;
    D.Invoke(D.Target(7),3);
    Exit;
  B3987:
    D.ReturnFrame();
    Exit;
  B3988:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4006); goto B4006 end else begin D.Step(3994); goto B3994 end;
  B3994:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := SarLongInt(v1,3 and 31);
    D.ResultWord(v2);
    PC := 4000;
    D.Invoke(D.Target(7),4);
    Exit;
  B4000:
    D.ResultWord(234);
    PC := 4005;
    D.Invoke(D.Target(7),3);
    Exit;
  B4005:
    D.ReturnFrame();
    Exit;
  B4006:
    D.ResultWord(3);
    PC := 4010;
    D.Invoke(D.Target(7),4);
    Exit;
  B4010:
    D.ResultWord(140);
    PC := 4015;
    D.Invoke(D.Target(7),3);
    Exit;
  B4015:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 4019;
    D.Invoke(D.Target(7),4);
    Exit;
  B4019:
    D.ResultWord(234);
    PC := 4024;
    D.Invoke(D.Target(7),3);
    Exit;
  B4024:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 10;
    D.ReturnFrame();
    Exit;
  B4029:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(4040); goto B4040 end else begin D.Step(4034); goto B4034 end;
  B4034:
    D.ResultWord(136);
    PC := 4039;
    D.Invoke(D.Target(7),3);
    Exit;
  B4039:
    D.ReturnFrame();
    Exit;
  B4040:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 4044;
    D.Invoke(D.Target(7),4);
    Exit;
  B4044:
    D.ResultWord(234);
    PC := 4049;
    D.Invoke(D.Target(7),3);
    Exit;
  B4049:
    D.ReturnFrame();
    Exit;
  B4050:
    v1 := D.Argument();
    begin D.Step(4051); goto B4051 end;
  B4051:
    D.Trap('TRAP 69');
    Exit;
  B4054:
    D.ReturnFrame();
    Exit;
  B4055:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin PC := 4182; Exit end else begin D.Step(4060); goto B4060 end;
  B4060:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin PC := 4118; Exit end else begin D.Step(4064); goto B4064 end;
  B4064:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (6));
    v5 := Ord((v4>=0) and (v4<=4));
    D.ResultWord(v4);
    if v5=0 then begin PC := 4113; Exit end else begin D.Step(4074); goto B4074 end;
  B4074:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4077:
    D.ResultWord(234);
    PC := 4082;
    D.Invoke(D.Target(7),3);
    Exit;
  end;
  procedure Routine26_1;
  label B4082, B4083, B4087, B4092, B4097, B4098, B4102, B4107, B4112, B4113, B4114, B4117, B4118, B4128, B4132, B4137, B4142, B4147, B4151, B4156, B4161, B4166, B4171, B4176, B4177, B4178, B4181, B4182, B4195;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4082: goto B4082;
      4083: goto B4083;
      4087: goto B4087;
      4092: goto B4092;
      4097: goto B4097;
      4098: goto B4098;
      4102: goto B4102;
      4107: goto B4107;
      4112: goto B4112;
      4113: goto B4113;
      4114: goto B4114;
      4117: goto B4117;
      4118: goto B4118;
      4128: goto B4128;
      4132: goto B4132;
      4137: goto B4137;
      4142: goto B4142;
      4147: goto B4147;
      4151: goto B4151;
      4156: goto B4156;
      4161: goto B4161;
      4166: goto B4166;
      4171: goto B4171;
      4176: goto B4176;
      4177: goto B4177;
      4178: goto B4178;
      4181: goto B4181;
      4182: goto B4182;
      4195: goto B4195;
    else D.Trap('invalid continuation') end;
  B4082:
    D.ReturnFrame();
    Exit;
  B4083:
    D.ResultWord(2);
    PC := 4087;
    D.Invoke(D.Target(7),4);
    Exit;
  B4087:
    D.ResultWord(140);
    PC := 4092;
    D.Invoke(D.Target(7),3);
    Exit;
  B4092:
    D.ResultWord(234);
    PC := 4097;
    D.Invoke(D.Target(7),3);
    Exit;
  B4097:
    D.ReturnFrame();
    Exit;
  B4098:
    D.ResultWord(5);
    PC := 4102;
    D.Invoke(D.Target(7),4);
    Exit;
  B4102:
    D.ResultWord(140);
    PC := 4107;
    D.Invoke(D.Target(7),3);
    Exit;
  B4107:
    D.ResultWord(234);
    PC := 4112;
    D.Invoke(D.Target(7),3);
    Exit;
  B4112:
    D.ReturnFrame();
    Exit;
  B4113:
    v1 := D.Argument();
    begin D.Step(4114); goto B4114 end;
  B4114:
    D.Trap('TRAP 69');
    Exit;
  B4117:
    D.ReturnFrame();
    Exit;
  B4118:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (6));
    v5 := Ord((v4>=0) and (v4<=4));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(4177); goto B4177 end else begin D.Step(4128); goto B4128 end;
  B4128:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4132:
    D.ResultWord(138);
    PC := 4137;
    D.Invoke(D.Target(7),3);
    Exit;
  B4137:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 10;
    D.ReturnFrame();
    Exit;
  B4142:
    D.ResultWord(232);
    PC := 4147;
    D.Invoke(D.Target(7),3);
    Exit;
  B4147:
    D.ResultWord(3);
    PC := 4151;
    D.Invoke(D.Target(7),4);
    Exit;
  B4151:
    D.ResultWord(140);
    PC := 4156;
    D.Invoke(D.Target(7),3);
    Exit;
  B4156:
    D.ResultWord(233);
    PC := 4161;
    D.Invoke(D.Target(7),3);
    Exit;
  B4161:
    D.ResultWord(234);
    PC := 4166;
    D.Invoke(D.Target(7),3);
    Exit;
  B4166:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 10;
    D.ReturnFrame();
    Exit;
  B4171:
    D.ResultWord(234);
    PC := 4176;
    D.Invoke(D.Target(7),3);
    Exit;
  B4176:
    D.ReturnFrame();
    Exit;
  B4177:
    v1 := D.Argument();
    begin D.Step(4178); goto B4178 end;
  B4178:
    D.Trap('TRAP 69');
    Exit;
  B4181:
    D.ReturnFrame();
    Exit;
  B4182:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+12;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4195;
    D.Invoke(D.Target(8),1);
    Exit;
  B4195:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B4196, B4214, B4224, B4227, B4232, B4237, B4242, B4247, B4249, B4254, B4259, B4264, B4269, B4274, B4279, B4284, B4289, B4291, B4292, B4295, B4307, B4312, B4325, B4337, B4340, B4345, B4350, B4365, B4367, B4373, B4378, B4382, B4387, B4402, B4404, B4405, B4408, B4412, B4417, B4427, B4430, B4435, B4440, B4453, B4455, B4460, B4473, B4475, B4476, B4479, B4484, B4489, B4494, B4497, B4507, B4509, B4519, B4527, B4530, B4536, B4541, B4546, B4551, B4556, B4561, B4568, B4574, B4579, B4584, B4590, B4596, B4601, B4606, B4610, B4615, B4620, B4625, B4630, B4634, B4639, B4644, B4648, B4651, B4656, B4661, B4666;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4196: goto B4196;
      4214: goto B4214;
      4224: goto B4224;
      4227: goto B4227;
      4232: goto B4232;
      4237: goto B4237;
      4242: goto B4242;
      4247: goto B4247;
      4249: goto B4249;
      4254: goto B4254;
      4259: goto B4259;
      4264: goto B4264;
      4269: goto B4269;
      4274: goto B4274;
      4279: goto B4279;
      4284: goto B4284;
      4289: goto B4289;
      4291: goto B4291;
      4292: goto B4292;
      4295: goto B4295;
      4307: goto B4307;
      4312: goto B4312;
      4325: goto B4325;
      4337: goto B4337;
      4340: goto B4340;
      4345: goto B4345;
      4350: goto B4350;
      4365: goto B4365;
      4367: goto B4367;
      4373: goto B4373;
      4378: goto B4378;
      4382: goto B4382;
      4387: goto B4387;
      4402: goto B4402;
      4404: goto B4404;
      4405: goto B4405;
      4408: goto B4408;
      4412: goto B4412;
      4417: goto B4417;
      4427: goto B4427;
      4430: goto B4430;
      4435: goto B4435;
      4440: goto B4440;
      4453: goto B4453;
      4455: goto B4455;
      4460: goto B4460;
      4473: goto B4473;
      4475: goto B4475;
      4476: goto B4476;
      4479: goto B4479;
      4484: goto B4484;
      4489: goto B4489;
      4494: goto B4494;
      4497: goto B4497;
      4507: goto B4507;
      4509: goto B4509;
      4519: goto B4519;
      4527: goto B4527;
      4530: goto B4530;
      4536: goto B4536;
      4541: goto B4541;
      4546: goto B4546;
      4551: goto B4551;
      4556: goto B4556;
      4561: goto B4561;
      4568: goto B4568;
      4574: goto B4574;
      4579: goto B4579;
      4584: goto B4584;
      4590: goto B4590;
      4596: goto B4596;
      4601: goto B4601;
      4606: goto B4606;
      4610: goto B4610;
      4615: goto B4615;
      4620: goto B4620;
      4625: goto B4625;
      4630: goto B4630;
      4634: goto B4634;
      4639: goto B4639;
      4644: goto B4644;
      4648: goto B4648;
      4651: goto B4651;
      4656: goto B4656;
      4661: goto B4661;
      4666: goto B4666;
    else D.Trap('invalid continuation') end;
  B4196:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+135;
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Pool()+140;
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Pool()+145;
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v6);
    PC := 4214;
    D.Enter(12,D.Frame^);
    Exit;
  B4214:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (6));
    v5 := Ord((v4>=0) and (v4<=4));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(4291); goto B4291 end else begin D.Step(4224); goto B4224 end;
  B4224:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4227:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    if v3=0 then begin D.Step(4295); goto B4295 end else begin D.Step(4232); goto B4232 end;
  B4232:
    D.ResultWord(181);
    PC := 4237;
    D.Invoke(D.Target(7),3);
    Exit;
  B4237:
    D.ResultWord(232);
    PC := 4242;
    D.Invoke(D.Target(7),3);
    Exit;
  B4242:
    D.ResultWord(232);
    PC := 4247;
    D.Invoke(D.Target(7),3);
    Exit;
  B4247:
    begin D.Step(4295); goto B4295 end;
  B4249:
    D.ResultWord(181);
    PC := 4254;
    D.Invoke(D.Target(7),3);
    Exit;
  B4254:
    D.ResultWord(232);
    PC := 4259;
    D.Invoke(D.Target(7),3);
    Exit;
  B4259:
    D.ResultWord(240);
    PC := 4264;
    D.Invoke(D.Target(7),3);
    Exit;
  B4264:
    D.ResultWord(181);
    PC := 4269;
    D.Invoke(D.Target(7),3);
    Exit;
  B4269:
    D.ResultWord(232);
    PC := 4274;
    D.Invoke(D.Target(7),3);
    Exit;
  B4274:
    D.ResultWord(240);
    PC := 4279;
    D.Invoke(D.Target(7),3);
    Exit;
  B4279:
    D.ResultWord(232);
    PC := 4284;
    D.Invoke(D.Target(7),3);
    Exit;
  B4284:
    D.ResultWord(232);
    PC := 4289;
    D.Invoke(D.Target(7),3);
    Exit;
  B4289:
    begin D.Step(4295); goto B4295 end;
  B4291:
    v1 := D.Argument();
    begin D.Step(4292); goto B4292 end;
  B4292:
    D.Trap('TRAP 69');
    Exit;
  B4295:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Check(D.Frame^+5);
    v5 := D.Token(8,9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4307;
    D.Invoke(D.Target(8),7);
    Exit;
  B4307:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(4325); goto B4325 end else begin D.Step(4312); goto B4312 end;
  B4312:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+12;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4325;
    D.Invoke(D.Target(8),1);
    Exit;
  B4325:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (6));
    v5 := Ord((v4>=0) and (v4<=4));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(4404); goto B4404 end else begin D.Step(4337); goto B4337 end;
  B4337:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4340:
    D.ResultWord(233);
    PC := 4345;
    D.Invoke(D.Target(7),3);
    Exit;
  B4345:
    D.ResultWord(233);
    PC := 4350;
    D.Invoke(D.Target(7),3);
    Exit;
  B4350:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Check(Int64(v6)+32);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(32);
    PC := 4365;
    D.Invoke(D.Target(7),30);
    Exit;
  B4365:
    begin D.Step(4408); goto B4408 end;
  B4367:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4382); goto B4382 end else begin D.Step(4373); goto B4373 end;
  B4373:
    D.ResultWord(239);
    PC := 4378;
    D.Invoke(D.Target(7),3);
    Exit;
  B4378:
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(4408); goto B4408 end;
  B4382:
    D.ResultWord(233);
    PC := 4387;
    D.Invoke(D.Target(7),3);
    Exit;
  B4387:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Check(Int64(v6)+32);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(32);
    PC := 4402;
    D.Invoke(D.Target(7),30);
    Exit;
  B4402:
    begin D.Step(4408); goto B4408 end;
  B4404:
    v1 := D.Argument();
    begin D.Step(4405); goto B4405 end;
  B4405:
    D.Trap('TRAP 69');
    Exit;
  B4408:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4494); goto B4494 end else begin D.Step(4412); goto B4412 end;
  B4412:
    D.ResultWord(199);
    PC := 4417;
    D.Invoke(D.Target(7),3);
    Exit;
  B4417:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (6));
    v5 := Ord((v4>=0) and (v4<=4));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(4475); goto B4475 end else begin D.Step(4427); goto B4427 end;
  B4427:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4430:
    D.ResultWord(233);
    PC := 4435;
    D.Invoke(D.Target(7),3);
    Exit;
  B4435:
    D.ResultWord(233);
    PC := 4440;
    D.Invoke(D.Target(7),3);
    Exit;
  B4440:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v6);
    D.ResultWord(32);
    PC := 4453;
    D.Invoke(D.Target(7),30);
    Exit;
  B4453:
    begin D.Step(4479); goto B4479 end;
  B4455:
    D.ResultWord(233);
    PC := 4460;
    D.Invoke(D.Target(7),3);
    Exit;
  B4460:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v6);
    D.ResultWord(32);
    PC := 4473;
    D.Invoke(D.Target(7),30);
    Exit;
  B4473:
    begin D.Step(4479); goto B4479 end;
  B4475:
    v1 := D.Argument();
    begin D.Step(4476); goto B4476 end;
  B4476:
    D.Trap('TRAP 69');
    Exit;
  B4479:
    v1 := D.ExternalWord(D.Target(1),11);
    if v1=0 then begin D.Step(4489); goto B4489 end else begin D.Step(4484); goto B4484 end;
  B4484:
    D.ResultWord(193);
    PC := 4489;
    D.Invoke(D.Target(7),3);
    Exit;
  B4489:
    D.ResultWord(240);
    PC := 4494;
    D.Invoke(D.Target(7),3);
    Exit;
  B4494:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4509); goto B4509 end else begin D.Step(4497); goto B4497 end;
  B4497:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Token(8,14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4507;
    D.Invoke(D.Target(8),6);
    Exit;
  B4507:
    begin D.Step(4519); goto B4519 end;
  B4509:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Token(8,13);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4519;
    D.Invoke(D.Target(8),6);
    Exit;
  B4519:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+3)] := 0;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4644); goto B4644 end else begin D.Step(4527); goto B4527 end;
  B4527:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4620); goto B4620 end else begin D.Step(4530); goto B4530 end;
  B4530:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(4541); goto B4541 end else begin D.Step(4536); goto B4536 end;
  B4536:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B4541:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(4551); goto B4551 end else begin D.Step(4546); goto B4546 end;
  B4546:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 9;
    D.ReturnFrame();
    Exit;
  B4551:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(4561); goto B4561 end else begin D.Step(4556); goto B4556 end;
  B4556:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 10;
    D.ReturnFrame();
    Exit;
  B4561:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (31);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4584); goto B4584 end else begin D.Step(4568); goto B4568 end;
  B4568:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 4574;
    D.Invoke(D.Target(7),4);
    Exit;
  B4574:
    D.ResultWord(234);
    PC := 4579;
    D.Invoke(D.Target(7),3);
    Exit;
  B4579:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B4584:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4606); goto B4606 end else begin D.Step(4590); goto B4590 end;
  B4590:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := SarLongInt(v1,3 and 31);
    D.ResultWord(v2);
    PC := 4596;
    D.Invoke(D.Target(7),4);
    Exit;
  B4596:
    D.ResultWord(234);
    PC := 4601;
    D.Invoke(D.Target(7),3);
    Exit;
  B4601:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 9;
    D.ReturnFrame();
    Exit;
  B4606:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4610;
    D.Invoke(D.Target(7),4);
    Exit;
  B4610:
    D.ResultWord(138);
    PC := 4615;
    D.Invoke(D.Target(7),3);
    Exit;
  B4615:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 10;
    D.ReturnFrame();
    Exit;
  B4620:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(4630); goto B4630 end else begin D.Step(4625); goto B4625 end;
  B4625:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B4630:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4634;
    D.Invoke(D.Target(7),4);
    Exit;
  B4634:
    D.ResultWord(234);
    PC := 4639;
    D.Invoke(D.Target(7),3);
    Exit;
  B4639:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B4644:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 4648;
    D.Enter(16,D.Frame^);
    Exit;
  B4648:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4661); goto B4661 end else begin D.Step(4651); goto B4651 end;
  B4651:
    D.ResultWord(138);
    PC := 4656;
    D.Invoke(D.Target(7),3);
    Exit;
  B4656:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 10;
    D.ReturnFrame();
    Exit;
  B4661:
    D.ResultWord(234);
    PC := 4666;
    D.Invoke(D.Target(7),3);
    Exit;
  B4666:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B4671, B4679, B4692, B4709, B4713, B4727, B4729, B4741, B4746, B4759, B4763, B4783, B4788, B4791, B4801, B4803, B4813, B4821, B4824, B4830, B4835, B4840, B4845, B4850, B4855, B4862, B4868, B4873, B4878, B4882, B4887, B4892, B4897, B4902, B4906, B4911, B4916, B4921, B4924, B4929, B4934, B4939, B4944, B4957;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      4671: goto B4671;
      4679: goto B4679;
      4692: goto B4692;
      4709: goto B4709;
      4713: goto B4713;
      4727: goto B4727;
      4729: goto B4729;
      4741: goto B4741;
      4746: goto B4746;
      4759: goto B4759;
      4763: goto B4763;
      4783: goto B4783;
      4788: goto B4788;
      4791: goto B4791;
      4801: goto B4801;
      4803: goto B4803;
      4813: goto B4813;
      4821: goto B4821;
      4824: goto B4824;
      4830: goto B4830;
      4835: goto B4835;
      4840: goto B4840;
      4845: goto B4845;
      4850: goto B4850;
      4855: goto B4855;
      4862: goto B4862;
      4868: goto B4868;
      4873: goto B4873;
      4878: goto B4878;
      4882: goto B4882;
      4887: goto B4887;
      4892: goto B4892;
      4897: goto B4897;
      4902: goto B4902;
      4906: goto B4906;
      4911: goto B4911;
      4916: goto B4916;
      4921: goto B4921;
      4924: goto B4924;
      4929: goto B4929;
      4934: goto B4934;
      4939: goto B4939;
      4944: goto B4944;
      4957: goto B4957;
    else D.Trap('invalid continuation') end;
  B4671:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=0 then begin D.Step(4692); goto B4692 end else begin D.Step(4679); goto B4679 end;
  B4679:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+3;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4692;
    D.Invoke(D.Target(8),1);
    Exit;
  B4692:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v12);
    D.ResultWord(32);
    PC := 4709;
    D.Invoke(D.Target(7),30);
    Exit;
  B4709:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(4729); goto B4729 end else begin D.Step(4713); goto B4713 end;
  B4713:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Check(D.Frame^+5);
    v6 := D.Token(8,9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4727;
    D.Invoke(D.Target(8),7);
    Exit;
  B4727:
    begin D.Step(4741); goto B4741 end;
  B4729:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Check(D.Frame^+5);
    v5 := D.Token(8,9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4741;
    D.Invoke(D.Target(8),7);
    Exit;
  B4741:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(4759); goto B4759 end else begin D.Step(4746); goto B4746 end;
  B4746:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+12;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4759;
    D.Invoke(D.Target(8),1);
    Exit;
  B4759:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(4788); goto B4788 end else begin D.Step(4763); goto B4763 end;
  B4763:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := LongInt(Int64(v12) - (32));
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v13);
    D.ResultWord(32);
    PC := 4783;
    D.Invoke(D.Target(7),30);
    Exit;
  B4783:
    D.ResultWord(199);
    PC := 4788;
    D.Invoke(D.Target(7),3);
    Exit;
  B4788:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4803); goto B4803 end else begin D.Step(4791); goto B4791 end;
  B4791:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Token(8,14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4801;
    D.Invoke(D.Target(8),6);
    Exit;
  B4801:
    begin D.Step(4813); goto B4813 end;
  B4803:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Token(8,13);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4813;
    D.Invoke(D.Target(8),6);
    Exit;
  B4813:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+3)] := 0;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4916); goto B4916 end else begin D.Step(4821); goto B4821 end;
  B4821:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4892); goto B4892 end else begin D.Step(4824); goto B4824 end;
  B4824:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(4835); goto B4835 end else begin D.Step(4830); goto B4830 end;
  B4830:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B4835:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(4845); goto B4845 end else begin D.Step(4840); goto B4840 end;
  B4840:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 9;
    D.ReturnFrame();
    Exit;
  B4845:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(4855); goto B4855 end else begin D.Step(4850); goto B4850 end;
  B4850:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 10;
    D.ReturnFrame();
    Exit;
  B4855:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (31);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4878); goto B4878 end else begin D.Step(4862); goto B4862 end;
  B4862:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 4868;
    D.Invoke(D.Target(7),4);
    Exit;
  B4868:
    D.ResultWord(234);
    PC := 4873;
    D.Invoke(D.Target(7),3);
    Exit;
  B4873:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B4878:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4882;
    D.Invoke(D.Target(7),4);
    Exit;
  B4882:
    D.ResultWord(138);
    PC := 4887;
    D.Invoke(D.Target(7),3);
    Exit;
  B4887:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 10;
    D.ReturnFrame();
    Exit;
  B4892:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(4902); goto B4902 end else begin D.Step(4897); goto B4897 end;
  B4897:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B4902:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4906;
    D.Invoke(D.Target(7),4);
    Exit;
  B4906:
    D.ResultWord(234);
    PC := 4911;
    D.Invoke(D.Target(7),3);
    Exit;
  B4911:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B4916:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(4944); goto B4944 end else begin D.Step(4921); goto B4921 end;
  B4921:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4934); goto B4934 end else begin D.Step(4924); goto B4924 end;
  B4924:
    D.ResultWord(138);
    PC := 4929;
    D.Invoke(D.Target(7),3);
    Exit;
  B4929:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 10;
    D.ReturnFrame();
    Exit;
  B4934:
    D.ResultWord(234);
    PC := 4939;
    D.Invoke(D.Target(7),3);
    Exit;
  B4939:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B4944:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+12;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4957;
    D.Invoke(D.Target(8),1);
    Exit;
  B4957:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B4958, B4972, B4977, B4983, B4986, B4988, B5000, B5005, B5012, B5020, B5029, B5032, B5033, B5041, B5044, B5045, B5053, B5056, B5057, B5065, B5068, B5069, B5077, B5080, B5081, B5089, B5092, B5093, B5106;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4958: goto B4958;
      4972: goto B4972;
      4977: goto B4977;
      4983: goto B4983;
      4986: goto B4986;
      4988: goto B4988;
      5000: goto B5000;
      5005: goto B5005;
      5012: goto B5012;
      5020: goto B5020;
      5029: goto B5029;
      5032: goto B5032;
      5033: goto B5033;
      5041: goto B5041;
      5044: goto B5044;
      5045: goto B5045;
      5053: goto B5053;
      5056: goto B5056;
      5057: goto B5057;
      5065: goto B5065;
      5068: goto B5068;
      5069: goto B5069;
      5077: goto B5077;
      5080: goto B5080;
      5081: goto B5081;
      5089: goto B5089;
      5092: goto B5092;
      5093: goto B5093;
      5106: goto B5106;
    else D.Trap('invalid continuation') end;
  B4958:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v4);
    PC := 4972;
    D.Invoke(D.Target(8),5);
    Exit;
  B4972:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 4977;
    D.Invoke(D.Target(8),5);
    Exit;
  B4977:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4986); goto B4986 end end else begin D.Step(4983); goto B4983 end;
  B4983:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(4986); goto B4986 end;
  B4986:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5000); goto B5000 end else begin D.Step(4988); goto B4988 end;
  B4988:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5000;
    D.Invoke(D.Target(8),1);
    Exit;
  B5000:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5005;
    D.Enter(11,D.Frame^);
    Exit;
  B5005:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(5020); goto B5020 end end else begin D.Step(5012); goto B5012 end;
  B5012:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 31);
    D.ResultWord(v4);
    begin D.Step(5020); goto B5020 end;
  B5020:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 16);
    if v4=0 then begin D.Step(5033); goto B5033 end else begin D.Step(5029); goto B5029 end;
  B5029:
    D.ResultWord(0);
    PC := 5032;
    D.Enter(26,D.Frame^);
    Exit;
  B5032:
    D.ReturnFrame();
    Exit;
  B5033:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 17);
    if v3=0 then begin D.Step(5045); goto B5045 end else begin D.Step(5041); goto B5041 end;
  B5041:
    D.ResultWord(0);
    PC := 5044;
    D.Enter(27,D.Frame^);
    Exit;
  B5044:
    D.ReturnFrame();
    Exit;
  B5045:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 19);
    if v3=0 then begin D.Step(5057); goto B5057 end else begin D.Step(5053); goto B5053 end;
  B5053:
    D.ResultWord(0);
    PC := 5056;
    D.Enter(28,D.Frame^);
    Exit;
  B5056:
    D.ReturnFrame();
    Exit;
  B5057:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 21);
    if v3=0 then begin D.Step(5069); goto B5069 end else begin D.Step(5065); goto B5065 end;
  B5065:
    D.ResultWord(1);
    PC := 5068;
    D.Enter(26,D.Frame^);
    Exit;
  B5068:
    D.ReturnFrame();
    Exit;
  B5069:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 22);
    if v3=0 then begin D.Step(5081); goto B5081 end else begin D.Step(5077); goto B5077 end;
  B5077:
    D.ResultWord(1);
    PC := 5080;
    D.Enter(27,D.Frame^);
    Exit;
  B5080:
    D.ReturnFrame();
    Exit;
  B5081:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 23);
    if v3=0 then begin D.Step(5093); goto B5093 end else begin D.Step(5089); goto B5089 end;
  B5089:
    D.ResultWord(1);
    PC := 5092;
    D.Enter(28,D.Frame^);
    Exit;
  B5092:
    D.ReturnFrame();
    Exit;
  B5093:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+150;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 5106;
    D.Invoke(D.Target(8),1);
    Exit;
  B5106:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B5107, B5118, B5127, B5132, B5134, B5146, B5161, B5173;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5107: goto B5107;
      5118: goto B5118;
      5127: goto B5127;
      5132: goto B5132;
      5134: goto B5134;
      5146: goto B5146;
      5161: goto B5161;
      5173: goto B5173;
    else D.Trap('invalid continuation') end;
  B5107:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5118;
    D.Enter(11,D.Frame^);
    Exit;
  B5118:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5132); goto B5132 end end else begin D.Step(5127); goto B5127 end;
  B5127:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 6);
    D.ResultWord(v3);
    begin D.Step(5132); goto B5132 end;
  B5132:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5146); goto B5146 end else begin D.Step(5134); goto B5134 end;
  B5134:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5146;
    D.Invoke(D.Target(8),1);
    Exit;
  B5146:
    v1 := D.Words[D.Global(9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(10)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 <> 6);
    if v8=0 then begin D.Step(5173); goto B5173 end else begin D.Step(5161); goto B5161 end;
  B5161:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5173;
    D.Invoke(D.Target(8),1);
    Exit;
  B5173:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Global(9)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Global(10)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := LongInt(Cardinal(v5) shl (2 and 31));
    v8 := LongInt(Int64(v3) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+3)];
    Inc(D.Words[D.Check(v2)],v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B5189, B5200, B5202, B5207, B5208, B5219, B5224, B5236, B5247, B5252;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5189: goto B5189;
      5200: goto B5200;
      5202: goto B5202;
      5207: goto B5207;
      5208: goto B5208;
      5219: goto B5219;
      5224: goto B5224;
      5236: goto B5236;
      5247: goto B5247;
      5252: goto B5252;
    else D.Trap('invalid continuation') end;
  B5189:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 5200;
    D.Enter(21,D.Frame^);
    Exit;
  B5200:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5208); goto B5208 end else begin D.Step(5202); goto B5202 end;
  B5202:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5207;
    D.Enter(11,D.Frame^);
    Exit;
  B5207:
    D.ReturnFrame();
    Exit;
  B5208:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Token(8,9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5219;
    D.Invoke(D.Target(8),7);
    Exit;
  B5219:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(5236); goto B5236 end else begin D.Step(5224); goto B5224 end;
  B5224:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5236;
    D.Invoke(D.Target(8),1);
    Exit;
  B5236:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+3)] := 0;
    v3 := D.ExternalWord(D.Target(1),11);
    if v3=0 then begin D.Step(5252); goto B5252 end else begin D.Step(5247); goto B5247 end;
  B5247:
    D.ResultWord(193);
    PC := 5252;
    D.Invoke(D.Target(7),3);
    Exit;
  B5252:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B5253, B5269, B5279, B5286, B5308, B5313, B5329;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5253: goto B5253;
      5269: goto B5269;
      5279: goto B5279;
      5286: goto B5286;
      5308: goto B5308;
      5313: goto B5313;
      5329: goto B5329;
    else D.Trap('invalid continuation') end;
  B5253:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := SarLongInt(v5,2 and 31);
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.ResultWord(v6);
    PC := 5269;
    D.Enter(5,D.Frame^);
    Exit;
  B5269:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Global(7)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+6)] := v5;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(5279); goto B5279 end;
  B5279:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(5308); goto B5308 end else begin D.Step(5286); goto B5286 end;
  B5286:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>16777215) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (7));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Bytes[D.ByteIndex(v7,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v8);
    v9 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(5279); goto B5279 end;
  B5308:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (3);
    if v2=0 then begin D.Step(5329); goto B5329 end else begin D.Step(5313); goto B5313 end;
  B5313:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>16777215) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(5308); goto B5308 end;
  B5329:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Cardinal(v4) shl (5 and 31));
    D.Words[D.Check(Int64(v3)+3)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B5341, B5352, B5355, B5366, B5371;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5341: goto B5341;
      5352: goto B5352;
      5355: goto B5355;
      5366: goto B5366;
      5371: goto B5371;
    else D.Trap('invalid continuation') end;
  B5341:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 5352;
    D.Enter(21,D.Frame^);
    Exit;
  B5352:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5366); goto B5366 end else begin D.Step(5355); goto B5355 end;
  B5355:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+154;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5366;
    D.Invoke(D.Target(8),1);
    Exit;
  B5366:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5371;
    D.Enter(11,D.Frame^);
    Exit;
  B5371:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B5372, B5383, B5386, B5397, B5402;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5372: goto B5372;
      5383: goto B5383;
      5386: goto B5386;
      5397: goto B5397;
      5402: goto B5402;
    else D.Trap('invalid continuation') end;
  B5372:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 5383;
    D.Enter(21,D.Frame^);
    Exit;
  B5383:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5397); goto B5397 end else begin D.Step(5386); goto B5386 end;
  B5386:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+158;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5397;
    D.Invoke(D.Target(8),1);
    Exit;
  B5397:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5402;
    D.Enter(11,D.Frame^);
    Exit;
  B5402:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    Inc(D.Words[D.Check(v2)],32);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B5409, B5430, B5433, B5442, B5446, B5447, B5451, B5452, B5456, B5457, B5461, B5462, B5466, B5467, B5471, B5472, B5486, B5490, B5491, B5495, B5496, B5497, B5509;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5409: goto B5409;
      5430: goto B5430;
      5433: goto B5433;
      5442: goto B5442;
      5446: goto B5446;
      5447: goto B5447;
      5451: goto B5451;
      5452: goto B5452;
      5456: goto B5456;
      5457: goto B5457;
      5461: goto B5461;
      5462: goto B5462;
      5466: goto B5466;
      5467: goto B5467;
      5471: goto B5471;
      5472: goto B5472;
      5486: goto B5486;
      5490: goto B5490;
      5491: goto B5491;
      5495: goto B5495;
      5496: goto B5496;
      5497: goto B5497;
      5509: goto B5509;
    else D.Trap('invalid continuation') end;
  B5409:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+168;
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := Ord((v6>=0) and (v6<=67));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(5496); goto B5496 end else begin D.Step(5430); goto B5430 end;
  B5430:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5433:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B5442:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5446;
    D.Enter(31,D.Frame^);
    Exit;
  B5446:
    D.ReturnFrame();
    Exit;
  B5447:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5451;
    D.Enter(23,D.Frame^);
    Exit;
  B5451:
    D.ReturnFrame();
    Exit;
  B5452:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5456;
    D.Enter(20,D.Frame^);
    Exit;
  B5456:
    D.ReturnFrame();
    Exit;
  B5457:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5461;
    D.Enter(24,D.Frame^);
    Exit;
  B5461:
    D.ReturnFrame();
    Exit;
  B5462:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5466;
    D.Enter(30,D.Frame^);
    Exit;
  B5466:
    D.ReturnFrame();
    Exit;
  B5467:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5471;
    D.Enter(29,D.Frame^);
    Exit;
  B5471:
    D.ReturnFrame();
    Exit;
  B5472:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Global(10)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    D.ForwardWords(v1,v7,4);
    D.ReturnFrame();
    Exit;
  B5486:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5490;
    D.Enter(32,D.Frame^);
    Exit;
  B5490:
    D.ReturnFrame();
    Exit;
  B5491:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5495;
    D.Enter(33,D.Frame^);
    Exit;
  B5495:
    D.ReturnFrame();
    Exit;
  B5496:
    v1 := D.Argument();
    begin D.Step(5497); goto B5497 end;
  B5497:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+162;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5509;
    D.Invoke(D.Target(8),1);
    Exit;
  B5509:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B5510;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5510: goto B5510;
    else D.Trap('invalid continuation') end;
  B5510:
    D.Words[D.Global(3)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(6)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(7)] := v2;
    D.Words[D.Global(9)] := 2147483520;
    v3 := -(1);
    D.Words[D.Global(10)] := v3;
    D.Words[D.Global(11)] := 2147483520;
    v4 := -(1);
    D.Words[D.Global(12)] := v4;
    D.Words[D.Global(13)] := 2147483520;
    v5 := -(1);
    D.Words[D.Global(14)] := v5;
    D.Words[D.Global(15)] := 2147483520;
    v6 := -(1);
    D.Words[D.Global(16)] := v6;
    D.Words[D.Global(17)] := 2147483520;
    v7 := -(1);
    D.Words[D.Global(18)] := v7;
    D.Words[D.Global(19)] := 2147483520;
    v8 := -(1);
    D.Words[D.Global(20)] := v8;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    136..157: Routine2;
    187..209: Routine7;
    253..320: Routine6;
    328..390: Routine5;
    398..429: Routine4;
    465..486: Routine3;
    516..535: Routine8;
    564..575: Routine1;
    614..796: Routine9;
    797..1121: Routine12;
    1122..1389: Routine13;
    1393..1592: Routine10;
    1593..1626: Routine14;
    1627..1644: Routine15;
    1645..1664: Routine16;
    1665..1693: Routine18;
    1694..2163: Routine17;
    2164..2491: Routine19;
    2493..3131: Routine20;
    3133..3302: Routine20_1;
    3303..3323: Routine21;
    3324..3410: Routine22;
    3414..3507: Routine23;
    3508..3587: Routine25;
    3589..4077: Routine26;
    4082..4195: Routine26_1;
    4196..4666: Routine27;
    4671..4957: Routine28;
    4958..5106: Routine24;
    5107..5173: Routine29;
    5189..5252: Routine30;
    5253..5329: Routine31;
    5341..5371: Routine32;
    5372..5402: Routine33;
    5409..5509: Routine11;
    5510..5510: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
