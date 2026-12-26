unit ExAot707_fcBugs;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from f77.2/fcBugs.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init707(var Image: TCodeModule);
procedure Run707(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init707(var Image: TCodeModule);
  const DataBytes: array[0..683] of Byte = (
    102,99,66,117,103,115,0,0,39,65,67,67,69,83,83,61,39,0,0,0,39,66,76,65,78,75,61,39,0,0,0,0,
    39,68,73,82,69,67,84,61,39,0,0,0,39,69,82,82,61,39,0,0,39,69,78,68,61,39,0,0,39,69,88,73,
    83,84,61,39,0,0,0,0,39,70,79,82,77,65,84,84,69,68,61,39,0,0,0,0,39,70,79,82,77,61,39,0,
    39,70,73,76,69,61,39,0,39,70,77,84,61,39,0,0,39,73,79,83,84,65,84,61,39,0,0,0,39,78,65,77,
    69,68,61,39,0,0,0,0,39,78,69,88,84,82,69,67,61,39,0,0,39,78,85,77,66,69,82,61,39,0,0,0,
    39,78,65,77,69,61,39,0,39,79,80,69,78,69,68,61,39,0,0,0,39,82,69,67,76,61,39,0,39,82,69,67,
    61,39,0,0,39,83,69,81,85,69,78,84,73,65,76,61,39,0,0,0,39,83,84,65,84,85,83,61,39,0,0,0,
    39,85,78,70,79,82,77,65,84,84,69,68,61,39,0,0,39,85,78,73,84,61,39,0,39,105,110,118,80,107,119,39,
    0,0,0,0,127,0,0,0,140,0,0,0,153,0,0,0,166,0,0,0,179,0,0,0,192,0,0,0,205,0,0,0,
    218,0,0,0,244,0,0,0,231,0,0,0,1,1,0,0,14,1,0,0,53,1,0,0,40,1,0,0,27,1,0,0,
    66,1,0,0,79,1,0,0,92,1,0,0,105,1,0,0,118,1,0,0,131,1,0,0,144,1,0,0,39,105,110,118,
    100,39,0,0,39,40,39,0,39,44,39,0,39,43,39,0,39,47,39,0,39,41,39,0,39,45,39,0,39,58,39,58,
    0,0,0,0,39,67,99,110,115,116,39,0,39,73,99,110,115,116,39,0,39,46,39,0,39,65,39,0,39,73,39,0,
    39,70,39,0,39,69,39,0,39,71,39,0,39,68,39,0,39,76,39,0,39,88,39,0,39,80,39,0,39,72,39,0,
    39,84,76,39,0,0,0,0,39,84,82,39,0,0,0,0,39,84,39,0,39,83,80,39,0,0,0,0,39,83,83,39,
    0,0,0,0,39,83,39,0,39,66,78,39,0,0,0,0,39,66,90,39,0,0,0,0,39,105,110,118,100,39,0,0,
    191,1,0,0,57,3,0,0,204,1,0,0,0,2,0,0,243,1,0,0,182,2,0,0,57,3,0,0,91,2,0,0,
    57,3,0,0,104,2,0,0,117,2,0,0,57,3,0,0,143,2,0,0,130,2,0,0,57,3,0,0,156,2,0,0,
    78,2,0,0,57,3,0,0,26,2,0,0,195,2,0,0,234,2,0,0,208,2,0,0,221,2,0,0,169,2,0,0,
    17,3,0,0,247,2,0,0,4,3,0,0,30,3,0,0,43,3,0,0,217,1,0,0,230,1,0,0,13,2,0,0,
    65,2,0,0,52,2,0,0,39,2,0,0,70,3,0,0,24,0,0,0,48,0,0,0,27,0,0,0,107,0,0,0,
    171,1,0,0,2,0,0,0,20,0,0,0);

  begin with Image do begin
    Name := 'fcBugs'; Path := Name+'.pas';
    Pool := 163; Procs := 6; Code := Procs;
    Multi := 1; Extra := 20;
    Globals := 9; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 849;
    Imports[1].Target := 498;
    Imports[2].Target := 495;
    Imports[3].Target := 718;
  end end;

procedure Run707(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B24;
  begin
    case PC of
      24: goto B24;
    else D.Trap('invalid continuation') end;
  B24:
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B27, B31, B32, B39, B45;
  var v1, v2: LongInt;
  begin
    case PC of
      27: goto B27;
      31: goto B31;
      32: goto B32;
      39: goto B39;
      45: goto B45;
    else D.Trap('invalid continuation') end;
  B27:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(32); goto B32 end else begin D.Step(31); goto B31 end;
  B31:
    D.ReturnFrame();
    Exit;
  B32:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(39); goto B39 end;
  B39:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 45;
    D.Invoke(D.Target(4),16);
    Exit;
  B45:
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B48, B66, B67, B69, B76, B95;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      48: goto B48;
      66: goto B66;
      67: goto B67;
      69: goto B69;
      76: goto B76;
      95: goto B95;
    else D.Trap('invalid continuation') end;
  B48:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 div 4+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v3,v5);
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Global(3)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := Ord(v10 > 78);
    if v11=0 then begin D.Step(67); goto B67 end else begin D.Step(66); goto B66 end;
  B66:
    PC := 67;
    D.Enter(3,D.Frame^);
    Exit;
  B67:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(69); goto B69 end;
  B69:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(95); goto B95 end else begin D.Step(76); goto B76 end;
  B76:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Global(3);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(69); goto B69 end;
  B95:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Global(3);
    Inc(D.Words[D.Check(v3)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B107, B124, B127, B140, B153, B166, B179, B192, B205, B218, B231, B244, B257, B270, B283, B296, B309, B322, B335, B348, B361, B374, B387, B400, B413;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      107: goto B107;
      124: goto B124;
      127: goto B127;
      140: goto B140;
      153: goto B153;
      166: goto B166;
      179: goto B179;
      192: goto B192;
      205: goto B205;
      218: goto B218;
      231: goto B231;
      244: goto B244;
      257: goto B257;
      270: goto B270;
      283: goto B283;
      296: goto B296;
      309: goto B309;
      322: goto B322;
      335: goto B335;
      348: goto B348;
      361: goto B361;
      374: goto B374;
      387: goto B387;
      400: goto B400;
      413: goto B413;
    else D.Trap('invalid continuation') end;
  B107:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+65;
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord((v5>=0) and (v5<=21));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(413); goto B413 end else begin D.Step(124); goto B124 end;
  B124:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B127:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (9<0) or (9>v3) then D.Trap('range');
    v4 := LongInt(Int64(9) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B140:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+5;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (8<0) or (8>v3) then D.Trap('range');
    v4 := LongInt(Int64(8) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B153:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+8;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (9<0) or (9>v3) then D.Trap('range');
    v4 := LongInt(Int64(9) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B166:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+11;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (6<0) or (6>v3) then D.Trap('range');
    v4 := LongInt(Int64(6) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B179:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+13;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (6<0) or (6>v3) then D.Trap('range');
    v4 := LongInt(Int64(6) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B192:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+15;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (8<0) or (8>v3) then D.Trap('range');
    v4 := LongInt(Int64(8) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B205:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+18;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (12<0) or (12>v3) then D.Trap('range');
    v4 := LongInt(Int64(12) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B218:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+22;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (7<0) or (7>v3) then D.Trap('range');
    v4 := LongInt(Int64(7) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B231:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+24;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (7<0) or (7>v3) then D.Trap('range');
    v4 := LongInt(Int64(7) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B244:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+26;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (6<0) or (6>v3) then D.Trap('range');
    v4 := LongInt(Int64(6) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B257:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+28;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (9<0) or (9>v3) then D.Trap('range');
    v4 := LongInt(Int64(9) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B270:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+31;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (8<0) or (8>v3) then D.Trap('range');
    v4 := LongInt(Int64(8) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B283:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+34;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (10<0) or (10>v3) then D.Trap('range');
    v4 := LongInt(Int64(10) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B296:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+37;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (9<0) or (9>v3) then D.Trap('range');
    v4 := LongInt(Int64(9) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B309:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+40;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (7<0) or (7>v3) then D.Trap('range');
    v4 := LongInt(Int64(7) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B322:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+42;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (9<0) or (9>v3) then D.Trap('range');
    v4 := LongInt(Int64(9) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B335:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+45;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (7<0) or (7>v3) then D.Trap('range');
    v4 := LongInt(Int64(7) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B348:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+47;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (6<0) or (6>v3) then D.Trap('range');
    v4 := LongInt(Int64(6) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B361:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+49;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (13<0) or (13>v3) then D.Trap('range');
    v4 := LongInt(Int64(13) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B374:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+53;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (9<0) or (9>v3) then D.Trap('range');
    v4 := LongInt(Int64(9) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B387:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+56;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (14<0) or (14>v3) then D.Trap('range');
    v4 := LongInt(Int64(14) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B400:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+60;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (7<0) or (7>v3) then D.Trap('range');
    v4 := LongInt(Int64(7) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B413:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+62;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (8<0) or (8>v4) then D.Trap('range');
    v5 := LongInt(Int64(8) + (4));
    v6 := SarLongInt(v5,2 and 31);
    D.ForwardWords(v2,v3,v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B427, B444, B447, B460, B473, B486, B499, B512, B525, B538, B551, B564, B577, B590, B603, B616, B629, B642, B655, B668, B681, B694, B707, B720, B733, B746, B759, B772, B785, B798, B811, B824, B825;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      427: goto B427;
      444: goto B444;
      447: goto B447;
      460: goto B460;
      473: goto B473;
      486: goto B486;
      499: goto B499;
      512: goto B512;
      525: goto B525;
      538: goto B538;
      551: goto B551;
      564: goto B564;
      577: goto B577;
      590: goto B590;
      603: goto B603;
      616: goto B616;
      629: goto B629;
      642: goto B642;
      655: goto B655;
      668: goto B668;
      681: goto B681;
      694: goto B694;
      707: goto B707;
      720: goto B720;
      733: goto B733;
      746: goto B746;
      759: goto B759;
      772: goto B772;
      785: goto B785;
      798: goto B798;
      811: goto B811;
      824: goto B824;
      825: goto B825;
    else D.Trap('invalid continuation') end;
  B427:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+128;
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord((v5>=0) and (v5<=34));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(824); goto B824 end else begin D.Step(444); goto B444 end;
  B444:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B447:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+87;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (6<0) or (6>v3) then D.Trap('range');
    v4 := LongInt(Int64(6) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B460:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+89;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (3<0) or (3>v3) then D.Trap('range');
    v4 := LongInt(Int64(3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B473:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+90;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (3<0) or (3>v3) then D.Trap('range');
    v4 := LongInt(Int64(3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B486:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+91;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (3<0) or (3>v3) then D.Trap('range');
    v4 := LongInt(Int64(3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B499:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+92;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (3<0) or (3>v3) then D.Trap('range');
    v4 := LongInt(Int64(3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B512:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+93;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (3<0) or (3>v3) then D.Trap('range');
    v4 := LongInt(Int64(3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B525:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+94;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (3<0) or (3>v3) then D.Trap('range');
    v4 := LongInt(Int64(3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B538:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+95;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (4<0) or (4>v3) then D.Trap('range');
    v4 := LongInt(Int64(4) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B551:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+97;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (7<0) or (7>v3) then D.Trap('range');
    v4 := LongInt(Int64(7) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B564:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+99;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (7<0) or (7>v3) then D.Trap('range');
    v4 := LongInt(Int64(7) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B577:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+101;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (3<0) or (3>v3) then D.Trap('range');
    v4 := LongInt(Int64(3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B590:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+102;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (3<0) or (3>v3) then D.Trap('range');
    v4 := LongInt(Int64(3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B603:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+103;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (3<0) or (3>v3) then D.Trap('range');
    v4 := LongInt(Int64(3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B616:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+104;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (3<0) or (3>v3) then D.Trap('range');
    v4 := LongInt(Int64(3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B629:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+105;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (3<0) or (3>v3) then D.Trap('range');
    v4 := LongInt(Int64(3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B642:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+106;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (3<0) or (3>v3) then D.Trap('range');
    v4 := LongInt(Int64(3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B655:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+107;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (3<0) or (3>v3) then D.Trap('range');
    v4 := LongInt(Int64(3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B668:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+108;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (3<0) or (3>v3) then D.Trap('range');
    v4 := LongInt(Int64(3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B681:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+109;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (3<0) or (3>v3) then D.Trap('range');
    v4 := LongInt(Int64(3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B694:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+110;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (3<0) or (3>v3) then D.Trap('range');
    v4 := LongInt(Int64(3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B707:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+111;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (3<0) or (3>v3) then D.Trap('range');
    v4 := LongInt(Int64(3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B720:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+112;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (4<0) or (4>v3) then D.Trap('range');
    v4 := LongInt(Int64(4) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B733:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+114;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (4<0) or (4>v3) then D.Trap('range');
    v4 := LongInt(Int64(4) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B746:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+116;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (3<0) or (3>v3) then D.Trap('range');
    v4 := LongInt(Int64(3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B759:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+117;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (4<0) or (4>v3) then D.Trap('range');
    v4 := LongInt(Int64(4) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B772:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+119;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (4<0) or (4>v3) then D.Trap('range');
    v4 := LongInt(Int64(4) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B785:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+121;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (3<0) or (3>v3) then D.Trap('range');
    v4 := LongInt(Int64(3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B798:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+122;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (4<0) or (4>v3) then D.Trap('range');
    v4 := LongInt(Int64(4) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B811:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+124;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (4<0) or (4>v3) then D.Trap('range');
    v4 := LongInt(Int64(4) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B824:
    v1 := D.Argument();
    begin D.Step(825); goto B825 end;
  B825:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+126;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (6<0) or (6>v3) then D.Trap('range');
    v4 := LongInt(Int64(6) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B838;
  begin
    case PC of
      838: goto B838;
    else D.Trap('invalid continuation') end;
  B838:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    24..24: Routine1;
    27..45: Routine3;
    48..95: Routine2;
    107..413: Routine4;
    427..825: Routine5;
    838..838: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
