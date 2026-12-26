unit ExAot8_strEditor;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from lib/strEditor.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init8(var Image: TCodeModule);
procedure Run8(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init8(var Image: TCodeModule);
  const DataBytes: array[0..1619] of Byte = (
    115,116,114,69,100,105,116,111,114,0,0,0,37,115,0,0,0,0,0,0,57,16,0,0,174,16,0,0,174,16,0,0,
    133,16,0,0,72,16,0,0,43,16,0,0,124,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,
    174,16,0,0,174,16,0,0,174,16,0,0,142,16,0,0,174,16,0,0,160,16,0,0,174,16,0,0,174,16,0,0,
    53,16,0,0,174,16,0,0,174,16,0,0,115,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,
    174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,
    174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,
    174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,
    174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,
    174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,
    174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,
    174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,
    174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,
    174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,
    174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,
    174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,
    174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,
    174,16,0,0,102,16,0,0,108,16,0,0,67,16,0,0,62,16,0,0,174,16,0,0,174,16,0,0,89,16,0,0,
    97,16,0,0,84,16,0,0,77,16,0,0,48,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,
    174,16,0,0,131,15,0,0,168,15,0,0,174,16,0,0,225,15,0,0,174,16,0,0,174,16,0,0,240,15,0,0,
    244,15,0,0,0,0,0,0,174,32,0,0,34,33,0,0,34,33,0,0,247,32,0,0,189,32,0,0,157,32,0,0,
    240,32,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,
    0,33,0,0,34,33,0,0,19,33,0,0,34,33,0,0,34,33,0,0,169,32,0,0,34,33,0,0,34,33,0,0,
    231,32,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,
    34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,
    34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,
    34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,
    34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,
    34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,
    34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,
    34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,
    34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,
    34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,
    34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,
    34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,
    34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,218,32,0,0,224,32,0,0,
    184,32,0,0,179,32,0,0,34,33,0,0,34,33,0,0,206,32,0,0,211,32,0,0,201,32,0,0,194,32,0,0,
    163,32,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,34,33,0,0,235,31,0,0,19,32,0,0,
    34,33,0,0,81,32,0,0,34,33,0,0,34,33,0,0,96,32,0,0,100,32,0,0,148,34,0,0,255,13,0,0,
    12,30,0,0,212,1,0,0,151,2,0,0,41,33,0,0,132,1,0,0,196,1,0,0,253,2,0,0,145,3,0,0,
    30,3,0,0,63,4,0,0,1,5,0,0,216,4,0,0,26,5,0,0,71,5,0,0,117,5,0,0,180,5,0,0,
    217,5,0,0,238,5,0,0,5,6,0,0,130,6,0,0,4,7,0,0,73,7,0,0,146,7,0,0,157,7,0,0,
    180,7,0,0,194,7,0,0,230,7,0,0,10,8,0,0,45,8,0,0,74,8,0,0,123,8,0,0,76,9,0,0,
    169,8,0,0,222,8,0,0,18,9,0,0,120,9,0,0,194,9,0,0,83,10,0,0,114,10,0,0,156,10,0,0,
    1,11,0,0,154,11,0,0,224,11,0,0,7,12,0,0,88,12,0,0,149,12,0,0,157,12,0,0,205,12,0,0,
    84,13,0,0,147,13,0,0,217,13,0,0,180,16,0,0,195,16,0,0,223,16,0,0,237,16,0,0,250,16,0,0,
    7,17,0,0,53,17,0,0,101,17,0,0,143,17,0,0,10,18,0,0,17,18,0,0,25,18,0,0,139,18,0,0,
    45,18,0,0,37,19,0,0,217,19,0,0,109,20,0,0,68,21,0,0,139,21,0,0,200,21,0,0,30,22,0,0,
    122,22,0,0,215,22,0,0,88,23,0,0,131,23,0,0,248,23,0,0,109,24,0,0,23,25,0,0,205,25,0,0,
    236,25,0,0,77,26,0,0,189,26,0,0,13,27,0,0,88,27,0,0,160,27,0,0,54,28,0,0,205,28,0,0,
    17,29,0,0,82,29,0,0,142,29,0,0,120,29,0,0,189,29,0,0,176,33,0,0,123,34,0,0,6,0,0,0,
    6,0,0,0,5,0,0,0,8,0,0,0,2,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'strEditor'; Path := Name+'.pas';
    Pool := 302; Procs := 97; Code := Procs;
    Multi := 3; Extra := 22;
    Globals := 13; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 32;
    Imports[1].Target := 55;
    Imports[2].Target := 37;
    Imports[3].Target := 7;
    Imports[4].Target := 6;
  end end;

procedure Run8(var PC: Integer; const D: TDirectContext);
  procedure Routine6;
  label B388, B397, B412, B421, B451;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      388: goto B388;
      397: goto B397;
      412: goto B412;
      421: goto B421;
      451: goto B451;
    else D.Trap('invalid continuation') end;
  B388:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 7;
    begin D.Step(397); goto B397 end;
  B397:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(397); goto B397 end else begin D.Step(412); goto B412 end;
  B412:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(451); goto B451 end else begin D.Step(421); goto B421 end;
  B421:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := SarLongInt(v6,5 and 31);
    if (v7<0) or (v7>7) then D.Trap('range');
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := v9 and (31);
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := D.Check(v8);
    if Cardinal(v10)>31 then D.Trap('set element');
    D.Words[v11] := D.Words[v11] or (1 shl v10);
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+7)] := v13;
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(421); goto B421 end else begin D.Step(451); goto B451 end;
  B451:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B452;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      452: goto B452;
    else D.Trap('invalid continuation') end;
  B452:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and (31);
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := SarLongInt(v7,5 and 31);
    if (v8<0) or (v8>7) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v5)+(v8))];
    v10 := Ord((Cardinal(v4)<32) and Odd(Cardinal(v9) shr (v4 and 31)));
    D.ResultWord(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B468, B477, B483, B484, B522, B529, B534, B538, B583, B584, B589, B591, B606, B612, B625, B635, B662;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      468: goto B468;
      477: goto B477;
      483: goto B483;
      484: goto B484;
      522: goto B522;
      529: goto B529;
      534: goto B534;
      538: goto B538;
      583: goto B583;
      584: goto B584;
      589: goto B589;
      591: goto B591;
      606: goto B606;
      612: goto B612;
      625: goto B625;
      635: goto B635;
      662: goto B662;
    else D.Trap('invalid continuation') end;
  B468:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 477;
    D.Invoke(D.Target(3),4);
    Exit;
  B477:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(484); goto B484 end else begin D.Step(483); goto B483 end;
  B483:
    D.ReturnFrame();
    Exit;
  B484:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+3)] := 1;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+4)] := 1;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v6)+5)] := 5;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v8)+1)] := 0;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v10)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Token(1,1);
    D.Words[D.Check(Int64(v13)+6)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Token(1,7);
    D.Words[D.Check(Int64(v16)+7)] := v17;
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    D.ResultWord(v19);
    D.ResultWord(6);
    PC := 522;
    D.Invoke(D.Target(3),4);
    Exit;
  B522:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(538); goto B538 end else begin D.Step(529); goto B529 end;
  B529:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 534;
    D.Invoke(D.Target(3),5);
    Exit;
  B534:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B538:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(Int64(v3)+0)] := 1162629924;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := LongInt(Int64(v6) + (1));
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.Words[D.Check(Int64(v6)+0)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v9) + (4));
    v11 := LongInt(Int64(v10) + (1));
    v12 := -(1);
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.Words[D.Check(Int64(v10)+0)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := Ord(v13 <= 0);
    if v14=0 then begin D.Step(584); goto B584 end else begin D.Step(583); goto B583 end;
  B583:
    D.ReturnFrame();
    Exit;
  B584:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(591); goto B591 end else begin D.Step(589); goto B589 end;
  B589:
    D.Words[D.Check(D.Frame^+4)] := 2;
    begin D.Step(591); goto B591 end;
  B591:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(8);
    PC := 606;
    D.Invoke(D.Target(3),6);
    Exit;
  B606:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(625); goto B625 end else begin D.Step(612); goto B612 end;
  B612:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    begin D.Step(625); goto B625 end;
  B625:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(662); goto B662 end else begin D.Step(635); goto B635 end;
  B635:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.Words[D.Check(Int64(v7)+0)] := 2147483520;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+6)] := v11;
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(635); goto B635 end else begin D.Step(662); goto B662 end;
  B662:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B663, B672, B673, B687, B690, B700, B716, B725, B736, B747, B756, B761;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      663: goto B663;
      672: goto B672;
      673: goto B673;
      687: goto B687;
      690: goto B690;
      700: goto B700;
      716: goto B716;
      725: goto B725;
      736: goto B736;
      747: goto B747;
      756: goto B756;
      761: goto B761;
    else D.Trap('invalid continuation') end;
  B663:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(673); goto B673 end else begin D.Step(672); goto B672 end;
  B672:
    D.ReturnFrame();
    Exit;
  B673:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 <> 1162629924);
    if v6=0 then begin D.Step(690); goto B690 end else begin D.Step(687); goto B687 end;
  B687:
    D.Trap('TRAP 79');
    Exit;
  B690:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(725); goto B725 end else begin D.Step(700); goto B700 end;
  B700:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 716;
    D.Invoke(D.Target(3),6);
    Exit;
  B716:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(700); goto B700 end else begin D.Step(725); goto B725 end;
  B725:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 736;
    D.Invoke(D.Target(3),6);
    Exit;
  B736:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 747;
    D.Invoke(D.Target(3),6);
    Exit;
  B747:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 756;
    D.Invoke(D.Target(3),5);
    Exit;
  B756:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 761;
    D.Invoke(D.Target(3),5);
    Exit;
  B761:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B765, B771, B773, B786, B788, B796;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      765: goto B765;
      771: goto B771;
      773: goto B773;
      786: goto B786;
      788: goto B788;
      796: goto B796;
    else D.Trap('invalid continuation') end;
  B765:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(796); goto B796 end else begin D.Step(771); goto B771 end;
  B771:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(773); goto B773 end;
  B773:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    v9 := Ord(v4 <> v8);
    if v9=0 then begin D.Step(788); goto B788 end else begin D.Step(786); goto B786 end;
  B786:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B788:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(773); goto B773 end else begin D.Step(796); goto B796 end;
  B796:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B798, B819, B825, B843, B849, B851, B863, B886, B895;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      798: goto B798;
      819: goto B819;
      825: goto B825;
      843: goto B843;
      849: goto B849;
      851: goto B851;
      863: goto B863;
      886: goto B886;
      895: goto B895;
    else D.Trap('invalid continuation') end;
  B798:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) + (9));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) + (10));
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(1);
    PC := 819;
    D.Invoke(D.Target(3),6);
    Exit;
  B819:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(851); goto B851 end else begin D.Step(825); goto B825 end;
  B825:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (10));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    if v8=0 then begin D.Step(895); goto B895 end else begin D.Step(843); goto B843 end;
  B843:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Store(v3);
    D.ResultWord(1);
    PC := 849;
    D.IndirectCall();
    Exit;
  B849:
    begin D.Step(895); goto B895 end;
  B851:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(886); goto B886 end else begin D.Step(863); goto B863 end;
  B863:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    if (v8<0) or (v8>v10) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v7,v8)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v11);
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(863); goto B863 end else begin D.Step(886); goto B886 end;
  B886:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(0);
    begin D.Step(895); goto B895 end;
  B895:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Int64(v6) + (v6));
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := LongInt(Int64(v11) + (9));
    D.ForwardWords(v10,v12,2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B913, B933, B936, B940, B958, B962, B983, B985, B986, B1004, B1009, B1015, B1017, B1018, B1039, B1051, B1084, B1086;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      913: goto B913;
      933: goto B933;
      936: goto B936;
      940: goto B940;
      958: goto B958;
      962: goto B962;
      983: goto B983;
      985: goto B985;
      986: goto B986;
      1004: goto B1004;
      1009: goto B1009;
      1015: goto B1015;
      1017: goto B1017;
      1018: goto B1018;
      1039: goto B1039;
      1051: goto B1051;
      1084: goto B1084;
      1086: goto B1086;
    else D.Trap('invalid continuation') end;
  B913:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 1162629924);
    if v5=0 then begin D.Step(936); goto B936 end else begin D.Step(933); goto B933 end;
  B933:
    D.Trap('TRAP 79');
    Exit;
  B936:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(986); goto B986 end else begin D.Step(940); goto B940 end;
  B940:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Check(v3);
    if (0<0) or (0>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(0) + (0));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 958;
    D.Invoke(D.Target(3),6);
    Exit;
  B958:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(983); goto B983 end else begin D.Step(962); goto B962 end;
  B962:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Check(v3);
    if (0<0) or (0>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(0) + (0));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.Words[D.Check(Int64(v7)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B983:
    D.ResultWord(0);
    PC := 985;
    D.Enter(10,D.Frame^);
    Exit;
  B985:
    D.ReturnFrame();
    Exit;
  B986:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Check(v4);
    if (1<0) or (1>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(1) + (1));
    v8 := LongInt(Int64(v6) + (v7));
    D.ForwardWords(v1,v8,2);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := Ord(v9=0);
    if v10<>0 then begin D.ResultWord(1); begin D.Step(1015); goto B1015 end end else begin D.Step(1004); goto B1004 end;
  B1004:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1018); goto B1018 end else begin D.Step(1009); goto B1009 end;
  B1009:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1015;
    D.Enter(8,D.Frame^);
    Exit;
  B1015:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1018); goto B1018 end else begin D.Step(1017); goto B1017 end;
  B1017:
    D.ReturnFrame();
    Exit;
  B1018:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Check(v3);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Int64(v6) + (v6));
    v10 := LongInt(Int64(v8) + (v9));
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1039;
    D.Invoke(D.Target(3),6);
    Exit;
  B1039:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    D.Words[D.Check(D.Frame^+12)] := 2;
    v4 := Ord(v3 >= 2);
    if v4=0 then begin D.Step(1084); goto B1084 end else begin D.Step(1051); goto B1051 end;
  B1051:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v4) + (v4));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := LongInt(Int64(v12) - (1));
    v14 := D.Check(v11);
    if (v13<0) or (v13>D.Words[D.Check(v14+1)]) then D.Trap('dynamic array range');
    v15 := D.Words[v14];
    v16 := LongInt(Int64(v13) + (v13));
    v17 := LongInt(Int64(v15) + (v16));
    D.ForwardWords(v8,v17,2);
    v18 := D.Words[D.Check(D.Frame^+11)];
    v19 := LongInt(Int64(v18) - (1));
    D.Words[D.Check(D.Frame^+11)] := v19;
    v20 := D.Words[D.Check(D.Frame^+12)];
    v21 := Ord(v19 < v20);
    if v21=0 then begin D.Step(1051); goto B1051 end else begin D.Step(1084); goto B1084 end;
  B1084:
    D.ResultWord(1);
    PC := 1086;
    D.Enter(10,D.Frame^);
    Exit;
  B1086:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1087, B1107, B1110, B1138, B1143, B1148, B1150, B1162, B1168, B1189, B1191, B1196, B1215, B1228, B1230, B1239;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1087: goto B1087;
      1107: goto B1107;
      1110: goto B1110;
      1138: goto B1138;
      1143: goto B1143;
      1148: goto B1148;
      1150: goto B1150;
      1162: goto B1162;
      1168: goto B1168;
      1189: goto B1189;
      1191: goto B1191;
      1196: goto B1196;
      1215: goto B1215;
      1228: goto B1228;
      1230: goto B1230;
      1239: goto B1239;
    else D.Trap('invalid continuation') end;
  B1087:
    D.SaveValues();
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 1162629924);
    if v5=0 then begin D.Step(1110); goto B1110 end else begin D.Step(1107); goto B1107 end;
  B1107:
    D.Trap('TRAP 79');
    Exit;
  B1110:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^-2)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := LongInt(Int64(v5) + (v5));
    v9 := LongInt(Int64(v7) + (v8));
    D.ForwardWords(v1,v9,2);
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(D.Frame^-1)];
    v12 := LongInt(Int64(v10) - (v11));
    D.Words[D.Check(D.Frame^+10)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(D.Frame^-1)];
    v15 := LongInt(Int64(v13) - (v14));
    v16 := Ord(v12 > v15);
    if v16=0 then begin D.Step(1143); goto B1143 end else begin D.Step(1138); goto B1138 end;
  B1138:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(1143); goto B1143 end;
  B1143:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1150); goto B1150 end else begin D.Step(1148); goto B1148 end;
  B1148:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1150); goto B1150 end;
  B1150:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(Int64(v2)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := 0;
    begin D.Step(1162); goto B1162 end;
  B1162:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(1196); goto B1196 end else begin D.Step(1168); goto B1168 end;
  B1168:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+13)];
    D.Bytes[D.ByteIndex(v5,v6)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := v9 and (127);
    v11 := Ord(v10 < 32);
    if v11=0 then begin D.Step(1191); goto B1191 end else begin D.Step(1189); goto B1189 end;
  B1189:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1191); goto B1191 end;
  B1191:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1162); goto B1162 end;
  B1196:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(0);
    D.Words[D.Check(D.Frame^+9)] := 0;
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+14)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(1239); goto B1239 end else begin D.Step(1215); goto B1215 end;
  B1215:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := v4 and (127);
    v6 := Ord(v5 < 32);
    if v6=0 then begin D.Step(1230); goto B1230 end else begin D.Step(1228); goto B1228 end;
  B1228:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1230); goto B1230 end;
  B1230:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1215); goto B1215 end else begin D.Step(1239); goto B1239 end;
  B1239:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1240, B1250, B1262, B1266, B1268, B1270;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1240: goto B1240;
      1250: goto B1250;
      1262: goto B1262;
      1266: goto B1266;
      1268: goto B1268;
      1270: goto B1270;
    else D.Trap('invalid continuation') end;
  B1240:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Store(v4);
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v5);
    PC := 1250;
    D.IndirectCall();
    Exit;
  B1250:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (48));
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := Ord(v5 < 0);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1266); goto B1266 end end else begin D.Step(1262); goto B1262 end;
  B1262:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v4);
    begin D.Step(1266); goto B1266 end;
  B1266:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1270); goto B1270 end else begin D.Step(1268); goto B1268 end;
  B1268:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1270:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v1)+6)] := v7;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1281, B1289, B1291, B1293, B1295, B1297, B1301, B1304;
  var v1, v2: LongInt;
  begin
    case PC of
      1281: goto B1281;
      1289: goto B1289;
      1291: goto B1291;
      1293: goto B1293;
      1295: goto B1295;
      1297: goto B1297;
      1301: goto B1301;
      1304: goto B1304;
    else D.Trap('invalid continuation') end;
  B1281:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.ResultWord(3);
    PC := 1289;
    D.Enter(13,D.Frame^);
    Exit;
  B1289:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(1297); goto B1297 end end else begin D.Step(1291); goto B1291 end;
  B1291:
    D.ResultWord(7);
    PC := 1293;
    D.Enter(13,D.Frame^);
    Exit;
  B1293:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(1297); goto B1297 end end else begin D.Step(1295); goto B1295 end;
  B1295:
    D.ResultWord(7);
    PC := 1297;
    D.Enter(13,D.Frame^);
    Exit;
  B1297:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(1304); goto B1304 end else begin D.Step(1301); goto B1301 end;
  B1301:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1304); goto B1304 end;
  B1304:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1306, B1315;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1306: goto B1306;
      1315: goto B1315;
    else D.Trap('invalid continuation') end;
  B1306:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1315;
    D.Enter(6,D.Frame^);
    Exit;
  B1315:
    D.Words[D.Check(D.Frame^+7)] := 13;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := SarLongInt(v2,5 and 31);
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := v5 and (31);
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := D.Check(v4);
    if Cardinal(v6)>31 then D.Trap('set element');
    D.Words[v7] := D.Words[v7] or (1 shl v6);
    D.Words[D.Check(D.Frame^+7)] := 30;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := SarLongInt(v9,5 and 31);
    if (v10<0) or (v10>7) then D.Trap('range');
    v11 := LongInt(Int64(v8) + (v10));
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := v12 and (31);
    if (v13<0) or (v13>31) then D.Trap('range');
    v14 := D.Check(v11);
    if Cardinal(v13)>31 then D.Trap('set element');
    D.Words[v14] := D.Words[v14] or (1 shl v13);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1351, B1360, B1361, B1373, B1394;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1351: goto B1351;
      1360: goto B1360;
      1361: goto B1361;
      1373: goto B1373;
      1394: goto B1394;
    else D.Trap('invalid continuation') end;
  B1351:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(1361); goto B1361 end else begin D.Step(1360); goto B1360 end;
  B1360:
    D.ReturnFrame();
    Exit;
  B1361:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (2));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(1394); goto B1394 end else begin D.Step(1373); goto B1373 end;
  B1373:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v4,v6)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(1373); goto B1373 end else begin D.Step(1394); goto B1394 end;
  B1394:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1397, B1405, B1406, B1412, B1414, B1426, B1451;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1397: goto B1397;
      1405: goto B1405;
      1406: goto B1406;
      1412: goto B1412;
      1414: goto B1414;
      1426: goto B1426;
      1451: goto B1451;
    else D.Trap('invalid continuation') end;
  B1397:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1406); goto B1406 end else begin D.Step(1405); goto B1405 end;
  B1405:
    D.ReturnFrame();
    Exit;
  B1406:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1414); goto B1414 end else begin D.Step(1412); goto B1412 end;
  B1412:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1414); goto B1414 end;
  B1414:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(1451); goto B1451 end else begin D.Step(1426); goto B1426 end;
  B1426:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^-2)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := Ord(v10 < v11);
    if v12=0 then begin D.Step(1426); goto B1426 end else begin D.Step(1451); goto B1451 end;
  B1451:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1460, B1467, B1482, B1492, B1496;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1460: goto B1460;
      1467: goto B1467;
      1482: goto B1482;
      1492: goto B1492;
      1496: goto B1496;
    else D.Trap('invalid continuation') end;
  B1460:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 192);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1496); goto B1496 end end else begin D.Step(1467); goto B1467 end;
  B1467:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    v3 := LongInt(Int64(v2) - (65));
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(67108863) shr (v3 and 31)));
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1496); goto B1496 end end else begin D.Step(1482); goto B1482 end;
  B1482:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (48));
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1023) shr (v2 and 31)));
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1496); goto B1496 end end else begin D.Step(1492); goto B1492 end;
  B1492:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 95);
    D.ResultWord(v2);
    begin D.Step(1496); goto B1496 end;
  B1496:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1497, B1507, B1513, B1517;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1497: goto B1497;
      1507: goto B1507;
      1513: goto B1513;
      1517: goto B1517;
    else D.Trap('invalid continuation') end;
  B1497:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (127);
    v4 := Ord(v3 < 32);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1517); goto B1517 end end else begin D.Step(1507); goto B1507 end;
  B1507:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 160);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1517); goto B1517 end end else begin D.Step(1513); goto B1513 end;
  B1513:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 191);
    D.ResultWord(v2);
    begin D.Step(1517); goto B1517 end;
  B1517:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1518, B1525, B1528, B1530, B1533, B1536, B1540;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1518: goto B1518;
      1525: goto B1525;
      1528: goto B1528;
      1530: goto B1530;
      1533: goto B1533;
      1536: goto B1536;
      1540: goto B1540;
    else D.Trap('invalid continuation') end;
  B1518:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 32);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1540); goto B1540 end end else begin D.Step(1525); goto B1525 end;
  B1525:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1528;
    D.Enter(17,D.Frame^);
    Exit;
  B1528:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1533); goto B1533 end end else begin D.Step(1530); goto B1530 end;
  B1530:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1533;
    D.Enter(18,D.Frame^);
    Exit;
  B1533:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1540); goto B1540 end end else begin D.Step(1536); goto B1536 end;
  B1536:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 95);
    D.ResultWord(v2);
    begin D.Step(1540); goto B1540 end;
  B1540:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1541, B1547, B1552, B1564, B1569, B1574, B1583, B1585, B1588, B1593, B1602, B1604, B1609, B1618, B1620, B1623, B1628, B1637, B1639, B1644, B1662;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1541: goto B1541;
      1547: goto B1547;
      1552: goto B1552;
      1564: goto B1564;
      1569: goto B1569;
      1574: goto B1574;
      1583: goto B1583;
      1585: goto B1585;
      1588: goto B1588;
      1593: goto B1593;
      1602: goto B1602;
      1604: goto B1604;
      1609: goto B1609;
      1618: goto B1618;
      1620: goto B1620;
      1623: goto B1623;
      1628: goto B1628;
      1637: goto B1637;
      1639: goto B1639;
      1644: goto B1644;
      1662: goto B1662;
    else D.Trap('invalid continuation') end;
  B1541:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1547); goto B1547 end;
  B1547:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1569); goto B1569 end else begin D.Step(1552); goto B1552 end;
  B1552:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(1569); goto B1569 end else begin D.Step(1564); goto B1564 end;
  B1564:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1547); goto B1547 end;
  B1569:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1662); goto B1662 end else begin D.Step(1574); goto B1574 end;
  B1574:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v4);
    PC := 1583;
    D.Enter(17,D.Frame^);
    Exit;
  B1583:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1609); goto B1609 end else begin D.Step(1585); goto B1585 end;
  B1585:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1588); goto B1588 end;
  B1588:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1662); goto B1662 end else begin D.Step(1593); goto B1593 end;
  B1593:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v4);
    PC := 1602;
    D.Enter(17,D.Frame^);
    Exit;
  B1602:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1662); goto B1662 end else begin D.Step(1604); goto B1604 end;
  B1604:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1588); goto B1588 end;
  B1609:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v4);
    PC := 1618;
    D.Enter(19,D.Frame^);
    Exit;
  B1618:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1644); goto B1644 end else begin D.Step(1620); goto B1620 end;
  B1620:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1623); goto B1623 end;
  B1623:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1662); goto B1662 end else begin D.Step(1628); goto B1628 end;
  B1628:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v4);
    PC := 1637;
    D.Enter(19,D.Frame^);
    Exit;
  B1637:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1662); goto B1662 end else begin D.Step(1639); goto B1639 end;
  B1639:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1623); goto B1623 end;
  B1644:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    v6 := v5 and (127);
    v7 := Ord(v6 < 32);
    Inc(D.Words[D.Check(v1)],v7);
    v8 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(1662); goto B1662 end;
  B1662:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1666, B1674, B1678, B1682, B1687, B1699, B1704, B1709, B1718, B1720, B1725, B1736, B1738, B1743, B1752, B1754, B1759, B1770, B1772, B1777;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1666: goto B1666;
      1674: goto B1674;
      1678: goto B1678;
      1682: goto B1682;
      1687: goto B1687;
      1699: goto B1699;
      1704: goto B1704;
      1709: goto B1709;
      1718: goto B1718;
      1720: goto B1720;
      1725: goto B1725;
      1736: goto B1736;
      1738: goto B1738;
      1743: goto B1743;
      1752: goto B1752;
      1754: goto B1754;
      1759: goto B1759;
      1770: goto B1770;
      1772: goto B1772;
      1777: goto B1777;
    else D.Trap('invalid continuation') end;
  B1666:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1678); goto B1678 end else begin D.Step(1674); goto B1674 end;
  B1674:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B1678:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1682); goto B1682 end;
  B1682:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1704); goto B1704 end else begin D.Step(1687); goto B1687 end;
  B1687:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(1704); goto B1704 end else begin D.Step(1699); goto B1699 end;
  B1699:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1682); goto B1682 end;
  B1704:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1777); goto B1777 end else begin D.Step(1709); goto B1709 end;
  B1709:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v4);
    PC := 1718;
    D.Enter(17,D.Frame^);
    Exit;
  B1718:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1743); goto B1743 end else begin D.Step(1720); goto B1720 end;
  B1720:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1777); goto B1777 end else begin D.Step(1725); goto B1725 end;
  B1725:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    D.ResultWord(v5);
    PC := 1736;
    D.Enter(17,D.Frame^);
    Exit;
  B1736:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1777); goto B1777 end else begin D.Step(1738); goto B1738 end;
  B1738:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1720); goto B1720 end;
  B1743:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v4);
    PC := 1752;
    D.Enter(19,D.Frame^);
    Exit;
  B1752:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1777); goto B1777 end else begin D.Step(1754); goto B1754 end;
  B1754:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1777); goto B1777 end else begin D.Step(1759); goto B1759 end;
  B1759:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    D.ResultWord(v5);
    PC := 1770;
    D.Enter(19,D.Frame^);
    Exit;
  B1770:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1777); goto B1777 end else begin D.Step(1772); goto B1772 end;
  B1772:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1754); goto B1754 end;
  B1777:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    v6 := v5 and (127);
    v7 := Ord(v6 < 32);
    Inc(D.Words[D.Check(v1)],v7);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1796, B1802, B1807, B1819, B1839, B1844, B1856, B1861;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1796: goto B1796;
      1802: goto B1802;
      1807: goto B1807;
      1819: goto B1819;
      1839: goto B1839;
      1844: goto B1844;
      1856: goto B1856;
      1861: goto B1861;
    else D.Trap('invalid continuation') end;
  B1796:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1802); goto B1802 end;
  B1802:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1839); goto B1839 end else begin D.Step(1807); goto B1807 end;
  B1807:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 32);
    if v5=0 then begin D.Step(1839); goto B1839 end else begin D.Step(1819); goto B1819 end;
  B1819:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    v6 := v5 and (127);
    v7 := Ord(v6 < 32);
    Inc(D.Words[D.Check(v1)],v7);
    v8 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(1802); goto B1802 end;
  B1839:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1861); goto B1861 end else begin D.Step(1844); goto B1844 end;
  B1844:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(1861); goto B1861 end else begin D.Step(1856); goto B1856 end;
  B1856:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1839); goto B1839 end;
  B1861:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1865, B1871, B1876, B1890, B1895, B1900, B1914, B1934;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1865: goto B1865;
      1871: goto B1871;
      1876: goto B1876;
      1890: goto B1890;
      1895: goto B1895;
      1900: goto B1900;
      1914: goto B1914;
      1934: goto B1934;
    else D.Trap('invalid continuation') end;
  B1865:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1871); goto B1871 end;
  B1871:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1895); goto B1895 end else begin D.Step(1876); goto B1876 end;
  B1876:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 32);
    if v6=0 then begin D.Step(1895); goto B1895 end else begin D.Step(1890); goto B1890 end;
  B1890:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1871); goto B1871 end;
  B1895:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1934); goto B1934 end else begin D.Step(1900); goto B1900 end;
  B1900:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 32);
    if v6=0 then begin D.Step(1934); goto B1934 end else begin D.Step(1914); goto B1914 end;
  B1914:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^-2)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    v7 := v6 and (127);
    v8 := Ord(v7 < 32);
    Inc(D.Words[D.Check(v2)],v8);
    begin D.Step(1895); goto B1895 end;
  B1934:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1938, B1948;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1938: goto B1938;
      1948: goto B1948;
    else D.Trap('invalid continuation') end;
  B1938:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (11));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1948;
    D.Enter(15,D.Frame^);
    Exit;
  B1948:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1949, B1969;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1949: goto B1949;
      1969: goto B1969;
    else D.Trap('invalid continuation') end;
  B1949:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+13)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) + (11));
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+12)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 1969;
    D.Enter(16,D.Frame^);
    Exit;
  B1969:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1972, B1978, B1985;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1972: goto B1972;
      1978: goto B1978;
      1985: goto B1985;
    else D.Trap('invalid continuation') end;
  B1972:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=0 then begin D.Step(1985); goto B1985 end else begin D.Step(1978); goto B1978 end;
  B1978:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Store(v3);
    D.ResultWord(1);
    PC := 1985;
    D.IndirectCall();
    Exit;
  B1985:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1986, B1995, B1996, B2008, B2012, B2014, B2018;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1986: goto B1986;
      1995: goto B1995;
      1996: goto B1996;
      2008: goto B2008;
      2012: goto B2012;
      2014: goto B2014;
      2018: goto B2018;
    else D.Trap('invalid continuation') end;
  B1986:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1996); goto B1996 end else begin D.Step(1995); goto B1995 end;
  B1995:
    D.ReturnFrame();
    Exit;
  B1996:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := Abs(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+14)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(2014); goto B2014 end else begin D.Step(2008); goto B2008 end;
  B2008:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2012;
    D.Invoke(D.Target(2),20);
    Exit;
  B2012:
    begin D.Step(2018); goto B2018 end;
  B2014:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2018;
    D.Invoke(D.Target(2),22);
    Exit;
  B2018:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+14)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2022, B2032, B2037, B2043, B2049, B2053;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2022: goto B2022;
      2032: goto B2032;
      2037: goto B2037;
      2043: goto B2043;
      2049: goto B2049;
      2053: goto B2053;
    else D.Trap('invalid continuation') end;
  B2022:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (127);
    v4 := Ord(v3 < 32);
    if v4=0 then begin D.Step(2049); goto B2049 end else begin D.Step(2032); goto B2032 end;
  B2032:
    D.ResultWord(94);
    PC := 2037;
    D.Invoke(D.Target(2),1);
    Exit;
  B2037:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+64);
    D.ResultWord(v2);
    PC := 2043;
    D.Invoke(D.Target(2),1);
    Exit;
  B2043:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (14));
    Inc(D.Words[D.Check(v2)],2);
    D.ReturnFrame();
    Exit;
  B2049:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2053;
    D.Invoke(D.Target(2),1);
    Exit;
  B2053:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (14));
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2058, B2068, B2073, B2079, B2083, B2084, B2088, B2092;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2058: goto B2058;
      2068: goto B2068;
      2073: goto B2073;
      2079: goto B2079;
      2083: goto B2083;
      2084: goto B2084;
      2088: goto B2088;
      2092: goto B2092;
    else D.Trap('invalid continuation') end;
  B2058:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (127);
    v4 := Ord(v3 < 32);
    if v4=0 then begin D.Step(2084); goto B2084 end else begin D.Step(2068); goto B2068 end;
  B2068:
    D.ResultWord(94);
    PC := 2073;
    D.Invoke(D.Target(2),1);
    Exit;
  B2073:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+64);
    D.ResultWord(v2);
    PC := 2079;
    D.Invoke(D.Target(2),1);
    Exit;
  B2079:
    D.ResultWord(2);
    PC := 2083;
    D.Invoke(D.Target(2),20);
    Exit;
  B2083:
    D.ReturnFrame();
    Exit;
  B2084:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2088;
    D.Invoke(D.Target(2),1);
    Exit;
  B2088:
    D.ResultWord(1);
    PC := 2092;
    D.Invoke(D.Target(2),20);
    Exit;
  B2092:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2093, B2097, B2102, B2107, B2111, B2112, B2117, B2121;
  var v1, v2: LongInt;
  begin
    case PC of
      2093: goto B2093;
      2097: goto B2097;
      2102: goto B2102;
      2107: goto B2107;
      2111: goto B2111;
      2112: goto B2112;
      2117: goto B2117;
      2121: goto B2121;
    else D.Trap('invalid continuation') end;
  B2093:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(2112); goto B2112 end else begin D.Step(2097); goto B2097 end;
  B2097:
    D.ResultWord(32);
    PC := 2102;
    D.Invoke(D.Target(2),1);
    Exit;
  B2102:
    D.ResultWord(32);
    PC := 2107;
    D.Invoke(D.Target(2),1);
    Exit;
  B2107:
    D.ResultWord(2);
    PC := 2111;
    D.Invoke(D.Target(2),20);
    Exit;
  B2111:
    D.ReturnFrame();
    Exit;
  B2112:
    D.ResultWord(32);
    PC := 2117;
    D.Invoke(D.Target(2),1);
    Exit;
  B2117:
    D.ResultWord(1);
    PC := 2121;
    D.Invoke(D.Target(2),20);
    Exit;
  B2121:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2122, B2131, B2143, B2153, B2162, B2166, B2170;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2122: goto B2122;
      2131: goto B2131;
      2143: goto B2143;
      2153: goto B2153;
      2162: goto B2162;
      2166: goto B2166;
      2170: goto B2170;
    else D.Trap('invalid continuation') end;
  B2122:
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 2131;
    D.Enter(27,v3);
    Exit;
  B2131:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2162); goto B2162 end else begin D.Step(2143); goto B2143 end;
  B2143:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v3)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v6);
    PC := 2153;
    D.Enter(28,v7);
    Exit;
  B2153:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2143); goto B2143 end else begin D.Step(2162); goto B2162 end;
  B2162:
    D.ResultWord(0);
    PC := 2166;
    D.Invoke(D.Target(2),13);
    Exit;
  B2166:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2170;
    D.Enter(27,v2);
    Exit;
  B2170:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2171, B2189, B2199, B2208, B2212, B2216;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2171: goto B2171;
      2189: goto B2189;
      2199: goto B2199;
      2208: goto B2208;
      2212: goto B2212;
      2216: goto B2216;
    else D.Trap('invalid continuation') end;
  B2171:
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := Ord(v4 <= v7);
    if v8=0 then begin D.Step(2208); goto B2208 end else begin D.Step(2189); goto B2189 end;
  B2189:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v3)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v6);
    PC := 2199;
    D.Enter(28,v7);
    Exit;
  B2199:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2189); goto B2189 end else begin D.Step(2208); goto B2208 end;
  B2208:
    D.ResultWord(0);
    PC := 2212;
    D.Invoke(D.Target(2),13);
    Exit;
  B2212:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2216;
    D.Enter(27,v2);
    Exit;
  B2216:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2217, B2232, B2242, B2251, B2255, B2266, B2269;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2217: goto B2217;
      2232: goto B2232;
      2242: goto B2242;
      2251: goto B2251;
      2255: goto B2255;
      2266: goto B2266;
      2269: goto B2269;
    else D.Trap('invalid continuation') end;
  B2217:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord(v2 <= v5);
    if v6=0 then begin D.Step(2251); goto B2251 end else begin D.Step(2232); goto B2232 end;
  B2232:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v3)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v6);
    PC := 2242;
    D.Enter(28,v7);
    Exit;
  B2242:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2232); goto B2232 end else begin D.Step(2251); goto B2251 end;
  B2251:
    D.ResultWord(0);
    PC := 2255;
    D.Invoke(D.Target(2),13);
    Exit;
  B2255:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.Words[D.Check(Int64(v1)+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+12)];
    v8 := Ord(v5 = v7);
    if v8=0 then begin D.Step(2269); goto B2269 end else begin D.Step(2266); goto B2266 end;
  B2266:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2269;
    D.Enter(33,v1);
    Exit;
  B2269:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2270, B2278, B2281, B2282, B2286, B2293, B2296, B2297, B2301, B2304, B2305, B2317, B2321;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2270: goto B2270;
      2278: goto B2278;
      2281: goto B2281;
      2282: goto B2282;
      2286: goto B2286;
      2293: goto B2293;
      2296: goto B2296;
      2297: goto B2297;
      2301: goto B2301;
      2304: goto B2304;
      2305: goto B2305;
      2317: goto B2317;
      2321: goto B2321;
    else D.Trap('invalid continuation') end;
  B2270:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(2282); goto B2282 end else begin D.Step(2278); goto B2278 end;
  B2278:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2281;
    D.Enter(26,v1);
    Exit;
  B2281:
    D.ReturnFrame();
    Exit;
  B2282:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2286;
    D.Enter(25,v2);
    Exit;
  B2286:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(2297); goto B2297 end else begin D.Step(2293); goto B2293 end;
  B2293:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2296;
    D.Enter(32,v1);
    Exit;
  B2296:
    D.ReturnFrame();
    Exit;
  B2297:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2=0 then begin D.Step(2305); goto B2305 end else begin D.Step(2301); goto B2301 end;
  B2301:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2304;
    D.Enter(32,v1);
    Exit;
  B2304:
    D.ReturnFrame();
    Exit;
  B2305:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (127);
    v3 := Ord(v2 < 32);
    v4 := LongInt(Int64(1) + (v3));
    D.ResultWord(v4);
    PC := 2317;
    D.Invoke(D.Target(2),23);
    Exit;
  B2317:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2321;
    D.Enter(29,v2);
    Exit;
  B2321:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2322, B2331, B2334, B2335, B2353, B2360, B2364, B2365, B2369, B2372, B2373, B2379;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2322: goto B2322;
      2331: goto B2331;
      2334: goto B2334;
      2335: goto B2335;
      2353: goto B2353;
      2360: goto B2360;
      2364: goto B2364;
      2365: goto B2365;
      2369: goto B2369;
      2372: goto B2372;
      2373: goto B2373;
      2379: goto B2379;
    else D.Trap('invalid continuation') end;
  B2322:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(2335); goto B2335 end else begin D.Step(2331); goto B2331 end;
  B2331:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2334;
    D.Enter(26,v1);
    Exit;
  B2334:
    D.ReturnFrame();
    Exit;
  B2335:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v2,v4)];
    v8 := v7 and (127);
    v9 := Ord(v8 < 32);
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^)];
    PC := 2353;
    D.Enter(24,v10);
    Exit;
  B2353:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(2365); goto B2365 end else begin D.Step(2360); goto B2360 end;
  B2360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2364;
    D.Enter(30,v2);
    Exit;
  B2364:
    D.ReturnFrame();
    Exit;
  B2365:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2=0 then begin D.Step(2373); goto B2373 end else begin D.Step(2369); goto B2369 end;
  B2369:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2372;
    D.Enter(32,v1);
    Exit;
  B2372:
    D.ReturnFrame();
    Exit;
  B2373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(1) + (v1));
    D.ResultWord(v2);
    PC := 2379;
    D.Invoke(D.Target(2),25);
    Exit;
  B2379:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2380, B2387, B2390, B2391, B2423;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      2380: goto B2380;
      2387: goto B2387;
      2390: goto B2390;
      2391: goto B2391;
      2423: goto B2423;
    else D.Trap('invalid continuation') end;
  B2380:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2391); goto B2391 end else begin D.Step(2387); goto B2387 end;
  B2387:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2390;
    D.Enter(26,v1);
    Exit;
  B2390:
    D.ReturnFrame();
    Exit;
  B2391:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (13));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    if (v6<0) or (v6>v8) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v4,v6)];
    v10 := v9 and (127);
    v11 := Ord(v10 < 32);
    D.Words[D.Check(D.Frame^+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := LongInt(Int64(v12) + (14));
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := LongInt(Int64(1) + (v14));
    Dec(D.Words[D.Check(v13)],v15);
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Int64(1) + (v16));
    D.ResultWord(v17);
    PC := 2423;
    D.Invoke(D.Target(2),20);
    Exit;
  B2423:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B2424, B2431, B2440, B2443, B2444, B2451, B2462, B2467, B2488, B2493, B2497;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2424: goto B2424;
      2431: goto B2431;
      2440: goto B2440;
      2443: goto B2443;
      2444: goto B2444;
      2451: goto B2451;
      2462: goto B2462;
      2467: goto B2467;
      2488: goto B2488;
      2493: goto B2493;
      2497: goto B2497;
    else D.Trap('invalid continuation') end;
  B2424:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(2444); goto B2444 end else begin D.Step(2431); goto B2431 end;
  B2431:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord(v2 >= v5);
    if v6=0 then begin D.Step(2444); goto B2444 end else begin D.Step(2440); goto B2440 end;
  B2440:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2443;
    D.Enter(26,v1);
    Exit;
  B2443:
    D.ReturnFrame();
    Exit;
  B2444:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(2467); goto B2467 end else begin D.Step(2451); goto B2451 end;
  B2451:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v2,v4)];
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v7);
    PC := 2462;
    D.Enter(28,v8);
    Exit;
  B2462:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (13));
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  B2467:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(32);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (11));
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+11)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+12)];
    v13 := Ord(v10 < v12);
    if v13=0 then begin D.Step(2497); goto B2497 end else begin D.Step(2488); goto B2488 end;
  B2488:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(32);
    PC := 2493;
    D.Enter(28,v1);
    Exit;
  B2493:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (13));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(2497); goto B2497 end;
  B2497:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B2498, B2506, B2512, B2517, B2519, B2522, B2523, B2529, B2534, B2536, B2540, B2543, B2544, B2568, B2572, B2589, B2592, B2593, B2602, B2606, B2608, B2612, B2625, B2636, B2639, B2642;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2498: goto B2498;
      2506: goto B2506;
      2512: goto B2512;
      2517: goto B2517;
      2519: goto B2519;
      2522: goto B2522;
      2523: goto B2523;
      2529: goto B2529;
      2534: goto B2534;
      2536: goto B2536;
      2540: goto B2540;
      2543: goto B2543;
      2544: goto B2544;
      2568: goto B2568;
      2572: goto B2572;
      2589: goto B2589;
      2592: goto B2592;
      2593: goto B2593;
      2602: goto B2602;
      2606: goto B2606;
      2608: goto B2608;
      2612: goto B2612;
      2625: goto B2625;
      2636: goto B2636;
      2639: goto B2639;
      2642: goto B2642;
    else D.Trap('invalid continuation') end;
  B2498:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(2523); goto B2523 end else begin D.Step(2506); goto B2506 end;
  B2506:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2517); goto B2517 end end else begin D.Step(2512); goto B2512 end;
  B2512:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v2 >= v4);
    D.ResultWord(v5);
    begin D.Step(2517); goto B2517 end;
  B2517:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2523); goto B2523 end else begin D.Step(2519); goto B2519 end;
  B2519:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2522;
    D.Enter(26,v1);
    Exit;
  B2522:
    D.ReturnFrame();
    Exit;
  B2523:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2534); goto B2534 end end else begin D.Step(2529); goto B2529 end;
  B2529:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v2 = v4);
    D.ResultWord(v5);
    begin D.Step(2534); goto B2534 end;
  B2534:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2544); goto B2544 end else begin D.Step(2536); goto B2536 end;
  B2536:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2540;
    D.Enter(35,v2);
    Exit;
  B2540:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2543;
    D.Enter(37,v1);
    Exit;
  B2543:
    D.ReturnFrame();
    Exit;
  B2544:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v2,v4)];
    v8 := v7 and (127);
    v9 := Ord(v8 < 32);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := v10 and (127);
    v12 := Ord(v11 < 32);
    v13 := Ord(v9 <> v12);
    if v13=0 then begin D.Step(2612); goto B2612 end else begin D.Step(2568); goto B2568 end;
  B2568:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2=0 then begin D.Step(2593); goto B2593 end else begin D.Step(2572); goto B2572 end;
  B2572:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (13));
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v10);
    PC := 2589;
    D.Enter(28,v11);
    Exit;
  B2589:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2592;
    D.Enter(32,v1);
    Exit;
  B2592:
    D.ReturnFrame();
    Exit;
  B2593:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (127);
    v3 := Ord(v2 < 32);
    if v3=0 then begin D.Step(2608); goto B2608 end else begin D.Step(2602); goto B2602 end;
  B2602:
    D.ResultWord(1);
    PC := 2606;
    D.Invoke(D.Target(2),23);
    Exit;
  B2606:
    begin D.Step(2612); goto B2612 end;
  B2608:
    D.ResultWord(1);
    PC := 2612;
    D.Invoke(D.Target(2),25);
    Exit;
  B2612:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v8);
    PC := 2625;
    D.Enter(28,v9);
    Exit;
  B2625:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (13));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    v7 := Ord(v4 = v6);
    if v7=0 then begin D.Step(2642); goto B2642 end else begin D.Step(2636); goto B2636 end;
  B2636:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2639;
    D.Enter(26,v1);
    Exit;
  B2639:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2642;
    D.Enter(33,v1);
    Exit;
  B2642:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B2643, B2648, B2651, B2652, B2655, B2661, B2664, B2665, B2670, B2673;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2643: goto B2643;
      2648: goto B2648;
      2651: goto B2651;
      2652: goto B2652;
      2655: goto B2655;
      2661: goto B2661;
      2664: goto B2664;
      2665: goto B2665;
      2670: goto B2670;
      2673: goto B2673;
    else D.Trap('invalid continuation') end;
  B2643:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2652); goto B2652 end else begin D.Step(2648); goto B2648 end;
  B2648:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2651;
    D.Enter(26,v1);
    Exit;
  B2651:
    D.ReturnFrame();
    Exit;
  B2652:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2655;
    D.Enter(33,v1);
    Exit;
  B2655:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    if v3=0 then begin D.Step(2665); goto B2665 end else begin D.Step(2661); goto B2661 end;
  B2661:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2664;
    D.Enter(36,v1);
    Exit;
  B2664:
    D.ReturnFrame();
    Exit;
  B2665:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(32);
    PC := 2670;
    D.Enter(38,v1);
    Exit;
  B2670:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2673;
    D.Enter(33,v1);
    Exit;
  B2673:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B2674, B2678, B2681, B2687, B2690, B2692, B2695, B2701, B2710, B2713, B2715;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2674: goto B2674;
      2678: goto B2678;
      2681: goto B2681;
      2687: goto B2687;
      2690: goto B2690;
      2692: goto B2692;
      2695: goto B2695;
      2701: goto B2701;
      2710: goto B2710;
      2713: goto B2713;
      2715: goto B2715;
    else D.Trap('invalid continuation') end;
  B2674:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(2692); goto B2692 end else begin D.Step(2678); goto B2678 end;
  B2678:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2681;
    D.Enter(33,v1);
    Exit;
  B2681:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := v2 and (7);
    if v3=0 then begin D.Step(2715); goto B2715 end else begin D.Step(2687); goto B2687 end;
  B2687:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2690;
    D.Enter(33,v1);
    Exit;
  B2690:
    begin D.Step(2681); goto B2681 end;
  B2692:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2695;
    D.Enter(37,v1);
    Exit;
  B2695:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := v2 and (7);
    if v3=0 then begin D.Step(2715); goto B2715 end else begin D.Step(2701); goto B2701 end;
  B2701:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord(v2 < v5);
    if v6=0 then begin D.Step(2715); goto B2715 end else begin D.Step(2710); goto B2710 end;
  B2710:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2713;
    D.Enter(37,v1);
    Exit;
  B2713:
    begin D.Step(2695); goto B2695 end;
  B2715:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B2716, B2725, B2736, B2738, B2739, B2742, B2748, B2760, B2765, B2777, B2805, B2816;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      2716: goto B2716;
      2725: goto B2725;
      2736: goto B2736;
      2738: goto B2738;
      2739: goto B2739;
      2742: goto B2742;
      2748: goto B2748;
      2760: goto B2760;
      2765: goto B2765;
      2777: goto B2777;
      2805: goto B2805;
      2816: goto B2816;
    else D.Trap('invalid continuation') end;
  B2716:
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v2 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2736); goto B2736 end end else begin D.Step(2725); goto B2725 end;
  B2725:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v2,v4)];
    v8 := Ord(v7 <> 32);
    D.ResultWord(v8);
    begin D.Step(2736); goto B2736 end;
  B2736:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2739); goto B2739 end else begin D.Step(2738); goto B2738 end;
  B2738:
    D.ReturnFrame();
    Exit;
  B2739:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(2742); goto B2742 end;
  B2742:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(2765); goto B2765 end else begin D.Step(2748); goto B2748 end;
  B2748:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v3)];
    v7 := Ord(v6 = 32);
    if v7=0 then begin D.Step(2765); goto B2765 end else begin D.Step(2760); goto B2760 end;
  B2760:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2742); goto B2742 end;
  B2765:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(2805); goto B2805 end else begin D.Step(2777); goto B2777 end;
  B2777:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    if (v8<0) or (v8>v10) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+8)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    if (v13<0) or (v13>v15) then D.Trap('range');
    v16 := D.Bytes[D.ByteIndex(v12,v13)];
    D.Bytes[D.ByteIndex(v2,v8)] := Byte(v16);
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(D.Frame^+5)] := v18;
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := Ord(v18 > v19);
    if v20=0 then begin D.Step(2777); goto B2777 end else begin D.Step(2805); goto B2805 end;
  B2805:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := LongInt(Int64(v3) - (v5));
    Dec(D.Words[D.Check(v2)],v6);
    v7 := D.Words[D.Check(D.Frame^)];
    PC := 2816;
    D.Enter(32,v7);
    Exit;
  B2816:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B2817, B2821, B2827, B2839, B2844, B2850, B2854, B2856, B2857, B2863, B2866, B2867, B2879, B2882, B2883, B2903, B2918, B2921, B2930, B2942, B2947, B2956, B2962, B2969;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2817: goto B2817;
      2821: goto B2821;
      2827: goto B2827;
      2839: goto B2839;
      2844: goto B2844;
      2850: goto B2850;
      2854: goto B2854;
      2856: goto B2856;
      2857: goto B2857;
      2863: goto B2863;
      2866: goto B2866;
      2867: goto B2867;
      2879: goto B2879;
      2882: goto B2882;
      2883: goto B2883;
      2903: goto B2903;
      2918: goto B2918;
      2921: goto B2921;
      2930: goto B2930;
      2942: goto B2942;
      2947: goto B2947;
      2956: goto B2956;
      2962: goto B2962;
      2969: goto B2969;
    else D.Trap('invalid continuation') end;
  B2817:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(2821); goto B2821 end;
  B2821:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(2844); goto B2844 end else begin D.Step(2827); goto B2827 end;
  B2827:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v3)];
    v7 := Ord(v6 = 32);
    if v7=0 then begin D.Step(2844); goto B2844 end else begin D.Step(2839); goto B2839 end;
  B2839:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2821); goto B2821 end;
  B2844:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 = v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2854); goto B2854 end end else begin D.Step(2850); goto B2850 end;
  B2850:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := Ord(v1 = v3);
    D.ResultWord(v4);
    begin D.Step(2854); goto B2854 end;
  B2854:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2857); goto B2857 end else begin D.Step(2856); goto B2856 end;
  B2856:
    D.ReturnFrame();
    Exit;
  B2857:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(2867); goto B2867 end else begin D.Step(2863); goto B2863 end;
  B2863:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2866;
    D.Enter(41,v1);
    Exit;
  B2866:
    D.ReturnFrame();
    Exit;
  B2867:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := Ord(v4 > v9);
    if v10=0 then begin D.Step(2883); goto B2883 end else begin D.Step(2879); goto B2879 end;
  B2879:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2882;
    D.Enter(26,v1);
    Exit;
  B2882:
    D.ReturnFrame();
    Exit;
  B2883:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+13)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := Ord(v6 <= v8);
    if v9=0 then begin D.Step(2930); goto B2930 end else begin D.Step(2903); goto B2903 end;
  B2903:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v3)];
    v7 := v6 and (127);
    v8 := Ord(v7 < 32);
    if v8=0 then begin D.Step(2921); goto B2921 end else begin D.Step(2918); goto B2918 end;
  B2918:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2921); goto B2921 end;
  B2921:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2903); goto B2903 end else begin D.Step(2930); goto B2930 end;
  B2930:
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 >= 1);
    if v5=0 then begin D.Step(2956); goto B2956 end else begin D.Step(2942); goto B2942 end;
  B2942:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(32);
    PC := 2947;
    D.Enter(25,v1);
    Exit;
  B2947:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2942); goto B2942 end else begin D.Step(2956); goto B2956 end;
  B2956:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    PC := 2962;
    D.Enter(31,v3);
    Exit;
  B2962:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    PC := 2969;
    D.Enter(27,v5);
    Exit;
  B2969:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B2970, B2991, B2999, B3005, B3024, B3036;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2970: goto B2970;
      2991: goto B2991;
      2999: goto B2999;
      3005: goto B3005;
      3024: goto B3024;
      3036: goto B3036;
    else D.Trap('invalid continuation') end;
  B2970:
    D.Reserve(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+13)];
    v10 := D.Check(D.Frame^+5);
    v11 := D.Check(D.Frame^+4);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 2991;
    D.Enter(22,D.Frame^);
    Exit;
  B2991:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(3024); goto B3024 end else begin D.Step(2999); goto B2999 end;
  B2999:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(3024); goto B3024 end else begin D.Step(3005); goto B3005 end;
  B3005:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+4);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    if (v5<0) or (v5>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v4,v5)];
    v9 := v8 and (127);
    v10 := Ord(v9 < 32);
    Dec(D.Words[D.Check(v2)],v10);
    begin D.Step(3024); goto B3024 end;
  B3024:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v9);
    PC := 3036;
    D.Enter(27,v10);
    Exit;
  B3036:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+13)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B3040, B3061, B3075;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3040: goto B3040;
      3061: goto B3061;
      3075: goto B3075;
    else D.Trap('invalid continuation') end;
  B3040:
    D.Reserve(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+13)];
    v10 := D.Check(D.Frame^+5);
    v11 := D.Check(D.Frame^+4);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 3061;
    D.Enter(23,D.Frame^);
    Exit;
  B3061:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := LongInt(Int64(v2) - (v8));
    v10 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v9);
    PC := 3075;
    D.Enter(27,v10);
    Exit;
  B3075:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+13)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B3079, B3089, B3090, B3106, B3135, B3149, B3152, B3153, B3159;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      3079: goto B3079;
      3089: goto B3089;
      3090: goto B3090;
      3106: goto B3106;
      3135: goto B3135;
      3149: goto B3149;
      3152: goto B3152;
      3153: goto B3153;
      3159: goto B3159;
    else D.Trap('invalid continuation') end;
  B3079:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(3090); goto B3090 end else begin D.Step(3089); goto B3089 end;
  B3089:
    D.ReturnFrame();
    Exit;
  B3090:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(3135); goto B3135 end else begin D.Step(3106); goto B3106 end;
  B3106:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    if (v5<0) or (v5>v7) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v10) + (v11));
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+7)];
    if (v14<0) or (v14>v16) then D.Trap('range');
    v17 := D.Bytes[D.ByteIndex(v9,v14)];
    D.Bytes[D.ByteIndex(v2,v5)] := Byte(v17);
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := LongInt(Int64(v18) + (1));
    D.Words[D.Check(D.Frame^+7)] := v19;
    v20 := D.Words[D.Check(D.Frame^+8)];
    v21 := Ord(v19 > v20);
    if v21=0 then begin D.Step(3106); goto B3106 end else begin D.Step(3135); goto B3135 end;
  B3135:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+5)];
    Dec(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) + (15));
    v6 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v5)],v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    if v8=0 then begin D.Step(3153); goto B3153 end else begin D.Step(3149); goto B3149 end;
  B3149:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3152;
    D.Enter(32,v1);
    Exit;
  B3152:
    D.ReturnFrame();
    Exit;
  B3153:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 3159;
    D.Invoke(D.Target(2),25);
    Exit;
  B3159:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B3160, B3166, B3185, B3189, B3208, B3210, B3220;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3160: goto B3160;
      3166: goto B3166;
      3185: goto B3185;
      3189: goto B3189;
      3208: goto B3208;
      3210: goto B3210;
      3220: goto B3220;
    else D.Trap('invalid continuation') end;
  B3160:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(3189); goto B3189 end else begin D.Step(3166); goto B3166 end;
  B3166:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+13)];
    v10 := D.Check(D.Frame^+5);
    v11 := D.Check(D.Frame^+6);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 3185;
    D.Enter(20,D.Frame^);
    Exit;
  B3185:
    D.Release(2);
    begin D.Step(3210); goto B3210 end;
  B3189:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+13)];
    v10 := D.Check(D.Frame^+5);
    v11 := D.Check(D.Frame^+6);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 3208;
    D.Enter(22,D.Frame^);
    Exit;
  B3208:
    D.Release(2);
    begin D.Step(3210); goto B3210 end;
  B3210:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3220;
    D.Enter(45,v8);
    Exit;
  B3220:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B3221, B3224, B3228;
  var v1: LongInt;
  begin
    case PC of
      3221: goto B3221;
      3224: goto B3224;
      3228: goto B3228;
    else D.Trap('invalid continuation') end;
  B3221:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3224;
    D.Enter(44,v1);
    Exit;
  B3224:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 3228;
    D.Enter(46,v1);
    Exit;
  B3228:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B3229, B3250, B3269, B3276;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      3229: goto B3229;
      3250: goto B3250;
      3269: goto B3269;
      3276: goto B3276;
    else D.Trap('invalid continuation') end;
  B3229:
    D.Reserve(3);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+13)];
    v10 := D.Check(D.Frame^+5);
    v11 := D.Check(D.Frame^+6);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 3250;
    D.Enter(21,D.Frame^);
    Exit;
  B3250:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+14)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v9) + (v10));
    v12 := LongInt(Int64(v8) - (v11));
    v13 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v12);
    PC := 3269;
    D.Enter(27,v13);
    Exit;
  B3269:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3276;
    D.Enter(45,v5);
    Exit;
  B3276:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B3277, B3285, B3288, B3289, B3294, B3301, B3316, B3318, B3329, B3332, B3333, B3341, B3349, B3352, B3353, B3359, B3387, B3396, B3404, B3407, B3408, B3411;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      3277: goto B3277;
      3285: goto B3285;
      3288: goto B3288;
      3289: goto B3289;
      3294: goto B3294;
      3301: goto B3301;
      3316: goto B3316;
      3318: goto B3318;
      3329: goto B3329;
      3332: goto B3332;
      3333: goto B3333;
      3341: goto B3341;
      3349: goto B3349;
      3352: goto B3352;
      3353: goto B3353;
      3359: goto B3359;
      3387: goto B3387;
      3396: goto B3396;
      3404: goto B3404;
      3407: goto B3407;
      3408: goto B3408;
      3411: goto B3411;
    else D.Trap('invalid continuation') end;
  B3277:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(3289); goto B3289 end else begin D.Step(3285); goto B3285 end;
  B3285:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3288;
    D.Enter(26,v1);
    Exit;
  B3288:
    D.ReturnFrame();
    Exit;
  B3289:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3341); goto B3341 end else begin D.Step(3294); goto B3294 end;
  B3294:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3318); goto B3318 end else begin D.Step(3301); goto B3301 end;
  B3301:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+16);
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+17)];
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 3316;
    D.Enter(9,D.Frame^);
    Exit;
  B3316:
    D.Release(1);
    begin D.Step(3318); goto B3318 end;
  B3318:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+16)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v3 >= v6);
    if v7=0 then begin D.Step(3333); goto B3333 end else begin D.Step(3329); goto B3329 end;
  B3329:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3332;
    D.Enter(26,v1);
    Exit;
  B3332:
    D.ReturnFrame();
    Exit;
  B3333:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := LongInt(Int64(v2) + (3));
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(3359); goto B3359 end;
  B3341:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(3353); goto B3353 end else begin D.Step(3349); goto B3349 end;
  B3349:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3352;
    D.Enter(26,v1);
    Exit;
  B3352:
    D.ReturnFrame();
    Exit;
  B3353:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := LongInt(Int64(v2) + (3));
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(3359); goto B3359 end;
  B3359:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Check(Int64(v2)+16);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+16)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v1)+1)] := v6;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+12)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := LongInt(Int64(v13) + (11));
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := LongInt(Int64(v15) + (15));
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(v16);
    PC := 3387;
    D.Enter(11,D.Frame^);
    Exit;
  B3387:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+13)] := 0;
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 3396;
    D.Enter(27,v2);
    Exit;
  B3396:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(1)<32) and Odd(Cardinal(v3) shr (1 and 31)));
    if v4=0 then begin D.Step(3408); goto B3408 end else begin D.Step(3404); goto B3404 end;
  B3404:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3407;
    D.Enter(31,v1);
    Exit;
  B3407:
    D.ReturnFrame();
    Exit;
  B3408:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3411;
    D.Enter(34,v1);
    Exit;
  B3411:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B3412, B3419, B3422, B3423, B3434, B3437, B3438, B3469, B3474;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      3412: goto B3412;
      3419: goto B3419;
      3422: goto B3422;
      3423: goto B3423;
      3434: goto B3434;
      3437: goto B3437;
      3438: goto B3438;
      3469: goto B3469;
      3474: goto B3474;
    else D.Trap('invalid continuation') end;
  B3412:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3423); goto B3423 end else begin D.Step(3419); goto B3419 end;
  B3419:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3422;
    D.Enter(26,v1);
    Exit;
  B3422:
    D.ReturnFrame();
    Exit;
  B3423:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+16)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v3 >= v6);
    if v7=0 then begin D.Step(3438); goto B3438 end else begin D.Step(3434); goto B3434 end;
  B3434:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3437;
    D.Enter(26,v1);
    Exit;
  B3437:
    D.ReturnFrame();
    Exit;
  B3438:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Check(Int64(v2)+16);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+16)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v1)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+13)];
    D.Words[D.Check(Int64(v1)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+12)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := LongInt(Int64(v16) + (11));
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := LongInt(Int64(v18) + (15));
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v15);
    D.ResultWord(v17);
    D.ResultWord(v19);
    PC := 3469;
    D.Enter(11,D.Frame^);
    Exit;
  B3469:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3474;
    D.Enter(32,v1);
    Exit;
  B3474:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B3475, B3497, B3512, B3514, B3528;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      3475: goto B3475;
      3497: goto B3497;
      3512: goto B3512;
      3514: goto B3514;
      3528: goto B3528;
    else D.Trap('invalid continuation') end;
  B3475:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    if (v8<0) or (v8>v10) then D.Trap('range');
    D.Bytes[D.ByteIndex(v6,v8)] := Byte(0);
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+16)];
    v13 := Ord(v12 <> 2147483520);
    if v13=0 then begin D.Step(3514); goto B3514 end else begin D.Step(3497); goto B3497 end;
  B3497:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+16);
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+17)];
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 3512;
    D.Enter(9,D.Frame^);
    Exit;
  B3512:
    D.Release(1);
    begin D.Step(3514); goto B3514 end;
  B3514:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 3528;
    D.Invoke(D.Target(3),6);
    Exit;
  B3528:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := LongInt(Int64(v4) + (1));
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B3545, B3553, B3575, B3582;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3545: goto B3545;
      3553: goto B3553;
      3575: goto B3575;
      3582: goto B3582;
    else D.Trap('invalid continuation') end;
  B3545:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+21)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(3575); goto B3575 end else begin D.Step(3553); goto B3553 end;
  B3553:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+19)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+22)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+20)];
    if (v5<0) or (v5>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Words[D.Check(Int64(v1)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Check(Int64(v9)+22);
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Check(Int64(v11)+21);
    Dec(D.Words[D.Check(v12)],1);
    D.ReturnFrame();
    Exit;
  B3575:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 3582;
    D.IndirectCall();
    Exit;
  B3582:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B3583, B3616, B3619, B3631, B3634, B3642, B3650, B3657, B3660, B3666, B3670, B3675, B3688, B3695, B3712, B3728, B3743, B3750, B3760, B3765, B3769, B3774, B3781, B3794, B3797, B3802, B3810, B3816, B3818, B3822, B3828, B3830, B3841, B3857, B3864, B3871, B3873, B3875, B3877, B3879, B3887, B3894, B3899, B3901, B3905, B3912, B3927, B3929, B3930, B3937, B3939, B3954, B3956, B3957, B3967, B3971, B3975, B3982, B3984, B3990, B3993, B3995, B4000, B4002, B4004, B4006, B4008, B4012, B4019, B4021, B4027, B4030, B4032, B4037, B4039, B4041, B4047, B4049, B4051, B4057, B4059, B4061, B4063, B4065, B4068, B4072, B4080, B4082, B4084, B4091, B4106, B4133, B4137, B4139, B4142, B4144;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3583: goto B3583;
      3616: goto B3616;
      3619: goto B3619;
      3631: goto B3631;
      3634: goto B3634;
      3642: goto B3642;
      3650: goto B3650;
      3657: goto B3657;
      3660: goto B3660;
      3666: goto B3666;
      3670: goto B3670;
      3675: goto B3675;
      3688: goto B3688;
      3695: goto B3695;
      3712: goto B3712;
      3728: goto B3728;
      3743: goto B3743;
      3750: goto B3750;
      3760: goto B3760;
      3765: goto B3765;
      3769: goto B3769;
      3774: goto B3774;
      3781: goto B3781;
      3794: goto B3794;
      3797: goto B3797;
      3802: goto B3802;
      3810: goto B3810;
      3816: goto B3816;
      3818: goto B3818;
      3822: goto B3822;
      3828: goto B3828;
      3830: goto B3830;
      3841: goto B3841;
      3857: goto B3857;
      3864: goto B3864;
      3871: goto B3871;
      3873: goto B3873;
      3875: goto B3875;
      3877: goto B3877;
      3879: goto B3879;
      3887: goto B3887;
      3894: goto B3894;
      3899: goto B3899;
      3901: goto B3901;
      3905: goto B3905;
      3912: goto B3912;
      3927: goto B3927;
      3929: goto B3929;
      3930: goto B3930;
      3937: goto B3937;
      3939: goto B3939;
      3954: goto B3954;
      3956: goto B3956;
      3957: goto B3957;
      3967: goto B3967;
      3971: goto B3971;
      3975: goto B3975;
      3982: goto B3982;
      3984: goto B3984;
      3990: goto B3990;
      3993: goto B3993;
      3995: goto B3995;
      4000: goto B4000;
      4002: goto B4002;
      4004: goto B4004;
      4006: goto B4006;
      4008: goto B4008;
      4012: goto B4012;
      4019: goto B4019;
      4021: goto B4021;
      4027: goto B4027;
      4030: goto B4030;
      4032: goto B4032;
      4037: goto B4037;
      4039: goto B4039;
      4041: goto B4041;
      4047: goto B4047;
      4049: goto B4049;
      4051: goto B4051;
      4057: goto B4057;
      4059: goto B4059;
      4061: goto B4061;
      4063: goto B4063;
      4065: goto B4065;
      4068: goto B4068;
      4072: goto B4072;
      4080: goto B4080;
      4082: goto B4082;
      4084: goto B4084;
      4091: goto B4091;
      4106: goto B4106;
      4133: goto B4133;
      4137: goto B4137;
      4139: goto B4139;
      4142: goto B4142;
      4144: goto B4144;
    else D.Trap('invalid continuation') end;
  B3583:
    D.SaveValues();
    D.Reserve(16);
    v1 := D.Pool()+5;
    D.Words[D.Check(D.Frame^+24)] := v1;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    D.Words[D.Check(D.Frame^+17)] := 2147483520;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+18)] := v2;
    D.Words[D.Check(D.Frame^+19)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+20)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+17)] := v4;
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(3619); goto B3619 end else begin D.Step(3616); goto B3616 end;
  B3616:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    begin D.Step(3619); goto B3619 end;
  B3619:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 1162629924);
    if v4=0 then begin D.Step(3634); goto B3634 end else begin D.Step(3631); goto B3631 end;
  B3631:
    D.Trap('TRAP 79');
    Exit;
  B3634:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(3657); goto B3657 end else begin D.Step(3642); goto B3642 end;
  B3642:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(3657); goto B3657 end else begin D.Step(3650); goto B3650 end;
  B3650:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+16)] := v2;
    begin D.Step(3660); goto B3660 end;
  B3657:
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    begin D.Step(3660); goto B3660 end;
  B3660:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3670); goto B3670 end else begin D.Step(3666); goto B3666 end;
  B3666:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    begin D.Step(3670); goto B3670 end;
  B3670:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3675;
    D.Enter(14,D.Frame^);
    Exit;
  B3675:
    v1 := D.Pool()+3;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3688;
    D.Invoke(D.Target(2),5);
    Exit;
  B3688:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(3728); goto B3728 end else begin D.Step(3695); goto B3695 end;
  B3695:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 3712;
    D.Invoke(D.Target(3),6);
    Exit;
  B3712:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B3728:
    v1 := D.Check(D.Frame^+19);
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (4));
    D.ForwardWords(v1,v4,2);
    D.Words[D.Check(D.Frame^+21)] := 0;
    D.Words[D.Check(D.Frame^+22)] := 0;
    begin D.Step(3743); goto B3743 end;
  B3743:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3765); goto B3765 end else begin D.Step(3750); goto B3750 end;
  B3750:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(3765); goto B3765 end else begin D.Step(3760); goto B3760 end;
  B3760:
    v1 := D.Check(D.Frame^+21);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3743); goto B3743 end;
  B3765:
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 0;
    begin D.Step(3769); goto B3769 end;
  B3769:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3802); goto B3802 end else begin D.Step(3774); goto B3774 end;
  B3774:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(3802); goto B3802 end else begin D.Step(3781); goto B3781 end;
  B3781:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := v4 and (127);
    v6 := Ord(v5 < 32);
    if v6=0 then begin D.Step(3797); goto B3797 end else begin D.Step(3794); goto B3794 end;
  B3794:
    v1 := D.Check(D.Frame^+15);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3797); goto B3797 end;
  B3797:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3769); goto B3769 end;
  B3802:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.ResultWord(1);
    PC := 3810;
    D.Invoke(D.Target(2),23);
    Exit;
  B3810:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3818); goto B3818 end else begin D.Step(3816); goto B3816 end;
  B3816:
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(3818); goto B3818 end;
  B3818:
    D.ResultWord(1);
    PC := 3822;
    D.Invoke(D.Target(2),25);
    Exit;
  B3822:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3830); goto B3830 end else begin D.Step(3828); goto B3828 end;
  B3828:
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(3830); goto B3830 end;
  B3830:
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 0;
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(3857); goto B3857 end else begin D.Step(3841); goto B3841 end;
  B3841:
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+4;
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    begin D.Step(3857); goto B3857 end;
  B3857:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(3879); goto B3879 end else begin D.Step(3864); goto B3864 end;
  B3864:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    if v3=0 then begin D.Step(3875); goto B3875 end else begin D.Step(3871); goto B3871 end;
  B3871:
    PC := 3873;
    D.Enter(31,D.Frame^);
    Exit;
  B3873:
    begin D.Step(3901); goto B3901 end;
  B3875:
    PC := 3877;
    D.Enter(34,D.Frame^);
    Exit;
  B3877:
    begin D.Step(3901); goto B3901 end;
  B3879:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3901); goto B3901 end else begin D.Step(3887); goto B3887 end;
  B3887:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v4);
    PC := 3894;
    D.Enter(27,D.Frame^);
    Exit;
  B3894:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3901); goto B3901 end else begin D.Step(3899); goto B3899 end;
  B3899:
    PC := 3901;
    D.Enter(33,D.Frame^);
    Exit;
  B3901:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 3905;
    D.Enter(52,D.Frame^);
    Exit;
  B3905:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3930); goto B3930 end else begin D.Step(3912); goto B3912 end;
  B3912:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and (31);
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := SarLongInt(v4,5 and 31);
    if (v5<0) or (v5>7) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v6) shr (v2 and 31)));
    if v7=0 then begin D.Step(3930); goto B3930 end else begin D.Step(3927); goto B3927 end;
  B3927:
    PC := 3929;
    D.Enter(51,D.Frame^);
    Exit;
  B3929:
    D.ReturnFrame();
    Exit;
  B3930:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Store(v2);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v3);
    PC := 3937;
    D.IndirectCall();
    Exit;
  B3937:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3901); goto B3901 end else begin D.Step(3939); goto B3939 end;
  B3939:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and (31);
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := SarLongInt(v4,5 and 31);
    if (v5<0) or (v5>7) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v6) shr (v2 and 31)));
    if v7=0 then begin D.Step(3957); goto B3957 end else begin D.Step(3954); goto B3954 end;
  B3954:
    PC := 3956;
    D.Enter(51,D.Frame^);
    Exit;
  B3956:
    D.ReturnFrame();
    Exit;
  B3957:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := Ord((v2>=0) and (v2<=147));
    D.ResultWord(v2);
    if v3=0 then begin PC := 4269; Exit end else begin D.Step(3967); goto B3967 end;
  B3967:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3971:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 3975;
    D.Enter(52,D.Frame^);
    Exit;
  B3975:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Store(v2);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v3);
    PC := 3982;
    D.IndirectCall();
    Exit;
  B3982:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3901); goto B3901 end else begin D.Step(3984); goto B3984 end;
  B3984:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 136);
    if v2=0 then begin D.Step(3995); goto B3995 end else begin D.Step(3990); goto B3990 end;
  B3990:
    D.ResultWord(1);
    PC := 3993;
    D.Enter(46,D.Frame^);
    Exit;
  B3993:
    begin D.Step(3901); goto B3901 end;
  B3995:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(4004); goto B4004 end else begin D.Step(4000); goto B4000 end;
  B4000:
    PC := 4002;
    D.Enter(48,D.Frame^);
    Exit;
  B4002:
    begin D.Step(3901); goto B3901 end;
  B4004:
    PC := 4006;
    D.Enter(26,D.Frame^);
    Exit;
  B4006:
    begin D.Step(3901); goto B3901 end;
  B4008:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 4012;
    D.Enter(52,D.Frame^);
    Exit;
  B4012:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Store(v2);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v3);
    PC := 4019;
    D.IndirectCall();
    Exit;
  B4019:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3901); goto B3901 end else begin D.Step(4021); goto B4021 end;
  B4021:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 136);
    if v2=0 then begin D.Step(4032); goto B4032 end else begin D.Step(4027); goto B4027 end;
  B4027:
    D.ResultWord(0);
    PC := 4030;
    D.Enter(46,D.Frame^);
    Exit;
  B4030:
    begin D.Step(3901); goto B3901 end;
  B4032:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(4041); goto B4041 end else begin D.Step(4037); goto B4037 end;
  B4037:
    PC := 4039;
    D.Enter(47,D.Frame^);
    Exit;
  B4039:
    begin D.Step(3901); goto B3901 end;
  B4041:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 131);
    if v2=0 then begin D.Step(4051); goto B4051 end else begin D.Step(4047); goto B4047 end;
  B4047:
    PC := 4049;
    D.Enter(44,D.Frame^);
    Exit;
  B4049:
    begin D.Step(3901); goto B3901 end;
  B4051:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 130);
    if v2=0 then begin D.Step(4061); goto B4061 end else begin D.Step(4057); goto B4057 end;
  B4057:
    PC := 4059;
    D.Enter(43,D.Frame^);
    Exit;
  B4059:
    begin D.Step(3901); goto B3901 end;
  B4061:
    PC := 4063;
    D.Enter(26,D.Frame^);
    Exit;
  B4063:
    begin D.Step(3901); goto B3901 end;
  B4065:
    D.ResultWord(0);
    PC := 4068;
    D.Enter(27,D.Frame^);
    Exit;
  B4068:
    D.ResultWord(0);
    PC := 4072;
    D.Invoke(D.Target(2),13);
    Exit;
  B4072:
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 0;
    begin D.Step(3901); goto B3901 end;
  B4080:
    PC := 4082;
    D.Enter(50,D.Frame^);
    Exit;
  B4082:
    begin D.Step(3901); goto B3901 end;
  B4084:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(4133); goto B4133 end else begin D.Step(4091); goto B4091 end;
  B4091:
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+23)] := 0;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+25)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4133); goto B4133 end else begin D.Step(4106); goto B4106 end;
  B4106:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    v6 := v5 and (127);
    v7 := Ord(v6 < 32);
    Inc(D.Words[D.Check(v1)],v7);
    v8 := D.Words[D.Check(D.Frame^+23)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+23)] := v9;
    v10 := D.Words[D.Check(D.Frame^+25)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(4106); goto B4106 end else begin D.Step(4133); goto B4133 end;
  B4133:
    D.ResultWord(0);
    PC := 4137;
    D.Invoke(D.Target(2),13);
    Exit;
  B4137:
    begin D.Step(3901); goto B3901 end;
  B4139:
    D.ResultWord(0);
    PC := 4142;
    D.Enter(40,D.Frame^);
    Exit;
  B4142:
    begin D.Step(3901); goto B3901 end;
  B4144:
    D.ResultWord(1);
    PC := 4147;
    D.Enter(40,D.Frame^);
    Exit;
  end;
  procedure Routine1_1;
  label B4147, B4149, B4151, B4153, B4155, B4158, B4160, B4163, B4165, B4168, B4170, B4173, B4177, B4180, B4182, B4185, B4188, B4193, B4195, B4198, B4201, B4204, B4208, B4211, B4220, B4226, B4228, B4229, B4238, B4243, B4245, B4248, B4251, B4253, B4256, B4263, B4266, B4269, B4270, B4273;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4147: goto B4147;
      4149: goto B4149;
      4151: goto B4151;
      4153: goto B4153;
      4155: goto B4155;
      4158: goto B4158;
      4160: goto B4160;
      4163: goto B4163;
      4165: goto B4165;
      4168: goto B4168;
      4170: goto B4170;
      4173: goto B4173;
      4177: goto B4177;
      4180: goto B4180;
      4182: goto B4182;
      4185: goto B4185;
      4188: goto B4188;
      4193: goto B4193;
      4195: goto B4195;
      4198: goto B4198;
      4201: goto B4201;
      4204: goto B4204;
      4208: goto B4208;
      4211: goto B4211;
      4220: goto B4220;
      4226: goto B4226;
      4228: goto B4228;
      4229: goto B4229;
      4238: goto B4238;
      4243: goto B4243;
      4245: goto B4245;
      4248: goto B4248;
      4251: goto B4251;
      4253: goto B4253;
      4256: goto B4256;
      4263: goto B4263;
      4266: goto B4266;
      4269: goto B4269;
      4270: goto B4270;
      4273: goto B4273;
    else D.Trap('invalid continuation') end;
  B4147:
    begin PC := 3901; Exit end;
  B4149:
    PC := 4151;
    D.Enter(41,D.Frame^);
    Exit;
  B4151:
    begin PC := 3901; Exit end;
  B4153:
    PC := 4155;
    D.Enter(42,D.Frame^);
    Exit;
  B4155:
    begin PC := 3901; Exit end;
  B4158:
    PC := 4160;
    D.Enter(33,D.Frame^);
    Exit;
  B4160:
    begin PC := 3901; Exit end;
  B4163:
    PC := 4165;
    D.Enter(37,D.Frame^);
    Exit;
  B4165:
    begin PC := 3901; Exit end;
  B4168:
    PC := 4170;
    D.Enter(39,D.Frame^);
    Exit;
  B4170:
    begin PC := 3901; Exit end;
  B4173:
    D.ResultWord(32);
    PC := 4177;
    D.Enter(35,D.Frame^);
    Exit;
  B4177:
    begin PC := 3901; Exit end;
  B4180:
    PC := 4182;
    D.Enter(36,D.Frame^);
    Exit;
  B4182:
    begin PC := 3901; Exit end;
  B4185:
    D.ResultWord(0);
    PC := 4188;
    D.Enter(27,D.Frame^);
    Exit;
  B4188:
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin PC := 3901; Exit end;
  B4193:
    PC := 4195;
    D.Enter(34,D.Frame^);
    Exit;
  B4195:
    begin PC := 3901; Exit end;
  B4198:
    D.ResultWord(1);
    PC := 4201;
    D.Enter(49,D.Frame^);
    Exit;
  B4201:
    begin PC := 3901; Exit end;
  B4204:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 4208;
    D.Enter(49,D.Frame^);
    Exit;
  B4208:
    begin PC := 3901; Exit end;
  B4211:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2=0);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin PC := 3901; Exit end;
  B4220:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.ResultWord(0);
    PC := 4226;
    D.Invoke(D.Target(2),13);
    Exit;
  B4226:
    PC := 4228;
    D.Enter(51,D.Frame^);
    Exit;
  B4228:
    D.ReturnFrame();
    Exit;
  B4229:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    D.Words[D.Check(Int64(v1)+4)] := v3;
    begin PC := 3901; Exit end;
  B4238:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4243;
    D.Enter(12,D.Frame^);
    Exit;
  B4243:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4251); goto B4251 end else begin D.Step(4245); goto B4245 end;
  B4245:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 4248;
    D.Enter(38,D.Frame^);
    Exit;
  B4248:
    begin PC := 3901; Exit end;
  B4251:
    PC := 4253;
    D.Enter(26,D.Frame^);
    Exit;
  B4253:
    begin PC := 3901; Exit end;
  B4256:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Store(v2);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v3);
    PC := 4263;
    D.IndirectCall();
    Exit;
  B4263:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 4266;
    D.Enter(38,D.Frame^);
    Exit;
  B4266:
    begin PC := 3901; Exit end;
  B4269:
    v1 := D.Argument();
    begin D.Step(4270); goto B4270 end;
  B4270:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 4273;
    D.Enter(38,D.Frame^);
    Exit;
  B4273:
    begin PC := 3901; Exit end;
  end;
  procedure Routine53;
  label B4276, B4290;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4276: goto B4276;
      4290: goto B4290;
    else D.Trap('invalid continuation') end;
  B4276:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) - (3));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) + (15));
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 4290;
    D.Enter(15,D.Frame^);
    Exit;
  B4290:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B4291, B4316;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      4291: goto B4291;
      4316: goto B4316;
    else D.Trap('invalid continuation') end;
  B4291:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := LongInt(Int64(v12) + (15));
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+16)];
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v15);
    PC := 4316;
    D.Enter(16,D.Frame^);
    Exit;
  B4316:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B4319, B4325, B4332;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4319: goto B4319;
      4325: goto B4325;
      4332: goto B4332;
    else D.Trap('invalid continuation') end;
  B4319:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=0 then begin D.Step(4332); goto B4332 end else begin D.Step(4325); goto B4325 end;
  B4325:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Store(v3);
    D.ResultWord(1);
    PC := 4332;
    D.IndirectCall();
    Exit;
  B4332:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B4333, B4345;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4333: goto B4333;
      4345: goto B4345;
    else D.Trap('invalid continuation') end;
  B4333:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) + (v7));
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 4345;
    D.Invoke(D.Target(2),8);
    Exit;
  B4345:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B4346, B4358;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4346: goto B4346;
      4358: goto B4358;
    else D.Trap('invalid continuation') end;
  B4346:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+10)];
    v8 := LongInt(Int64(v5) + (v7));
    D.ResultWord(v3);
    D.ResultWord(v8);
    PC := 4358;
    D.Invoke(D.Target(2),8);
    Exit;
  B4358:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B4359, B4369, B4374, B4385, B4391, B4396, B4400, B4404;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4359: goto B4359;
      4369: goto B4369;
      4374: goto B4374;
      4385: goto B4385;
      4391: goto B4391;
      4396: goto B4396;
      4400: goto B4400;
      4404: goto B4404;
    else D.Trap('invalid continuation') end;
  B4359:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (127);
    v4 := Ord(v3 < 32);
    if v4=0 then begin D.Step(4396); goto B4396 end else begin D.Step(4369); goto B4369 end;
  B4369:
    D.ResultWord(94);
    PC := 4374;
    D.Invoke(D.Target(2),1);
    Exit;
  B4374:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+14)];
    v7 := Ord(v4 < v6);
    if v7=0 then begin D.Step(4404); goto B4404 end else begin D.Step(4385); goto B4385 end;
  B4385:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+64);
    D.ResultWord(v2);
    PC := 4391;
    D.Invoke(D.Target(2),1);
    Exit;
  B4391:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  B4396:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4400;
    D.Invoke(D.Target(2),1);
    Exit;
  B4400:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(4404); goto B4404 end;
  B4404:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B4405, B4415, B4420, B4429, B4435, B4439, B4443, B4444, B4448, B4452;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4405: goto B4405;
      4415: goto B4415;
      4420: goto B4420;
      4429: goto B4429;
      4435: goto B4435;
      4439: goto B4439;
      4443: goto B4443;
      4444: goto B4444;
      4448: goto B4448;
      4452: goto B4452;
    else D.Trap('invalid continuation') end;
  B4405:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (127);
    v4 := Ord(v3 < 32);
    if v4=0 then begin D.Step(4444); goto B4444 end else begin D.Step(4415); goto B4415 end;
  B4415:
    D.ResultWord(94);
    PC := 4420;
    D.Invoke(D.Target(2),1);
    Exit;
  B4420:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+14)];
    v6 := Ord(v3 < v5);
    if v6=0 then begin D.Step(4439); goto B4439 end else begin D.Step(4429); goto B4429 end;
  B4429:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+64);
    D.ResultWord(v2);
    PC := 4435;
    D.Invoke(D.Target(2),1);
    Exit;
  B4435:
    D.ResultWord(1);
    PC := 4439;
    D.Invoke(D.Target(2),20);
    Exit;
  B4439:
    D.ResultWord(1);
    PC := 4443;
    D.Invoke(D.Target(2),20);
    Exit;
  B4443:
    D.ReturnFrame();
    Exit;
  B4444:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4448;
    D.Invoke(D.Target(2),1);
    Exit;
  B4448:
    D.ResultWord(1);
    PC := 4452;
    D.Invoke(D.Target(2),20);
    Exit;
  B4452:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B4453, B4457, B4462, B4471, B4476, B4480, B4484, B4485, B4490, B4494;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4453: goto B4453;
      4457: goto B4457;
      4462: goto B4462;
      4471: goto B4471;
      4476: goto B4476;
      4480: goto B4480;
      4484: goto B4484;
      4485: goto B4485;
      4490: goto B4490;
      4494: goto B4494;
    else D.Trap('invalid continuation') end;
  B4453:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(4485); goto B4485 end else begin D.Step(4457); goto B4457 end;
  B4457:
    D.ResultWord(32);
    PC := 4462;
    D.Invoke(D.Target(2),1);
    Exit;
  B4462:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+14)];
    v6 := Ord(v3 < v5);
    if v6=0 then begin D.Step(4480); goto B4480 end else begin D.Step(4471); goto B4471 end;
  B4471:
    D.ResultWord(32);
    PC := 4476;
    D.Invoke(D.Target(2),1);
    Exit;
  B4476:
    D.ResultWord(1);
    PC := 4480;
    D.Invoke(D.Target(2),20);
    Exit;
  B4480:
    D.ResultWord(1);
    PC := 4484;
    D.Invoke(D.Target(2),20);
    Exit;
  B4484:
    D.ReturnFrame();
    Exit;
  B4485:
    D.ResultWord(32);
    PC := 4490;
    D.Invoke(D.Target(2),1);
    Exit;
  B4490:
    D.ResultWord(1);
    PC := 4494;
    D.Invoke(D.Target(2),20);
    Exit;
  B4494:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B4495, B4503, B4512, B4514, B4520, B4527, B4548, B4553, B4564, B4570, B4576, B4580, B4584, B4589, B4596, B4601, B4607, B4613, B4617;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4495: goto B4495;
      4503: goto B4503;
      4512: goto B4512;
      4514: goto B4514;
      4520: goto B4520;
      4527: goto B4527;
      4548: goto B4548;
      4553: goto B4553;
      4564: goto B4564;
      4570: goto B4570;
      4576: goto B4576;
      4580: goto B4580;
      4584: goto B4584;
      4589: goto B4589;
      4596: goto B4596;
      4601: goto B4601;
      4607: goto B4607;
      4613: goto B4613;
      4617: goto B4617;
    else D.Trap('invalid continuation') end;
  B4495:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(0);
    PC := 4503;
    D.Invoke(D.Target(2),27);
    Exit;
  B4503:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    PC := 4512;
    D.Enter(57,v5);
    Exit;
  B4512:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(4514); goto B4514 end;
  B4514:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(4589); goto B4589 end else begin D.Step(4520); goto B4520 end;
  B4520:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(4589); goto B4589 end else begin D.Step(4527); goto B4527 end;
  B4527:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (3));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if (v4<0) or (v4>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := v8 and (127);
    v10 := Ord(v9 < 32);
    if v10=0 then begin D.Step(4576); goto B4576 end else begin D.Step(4548); goto B4548 end;
  B4548:
    D.ResultWord(94);
    PC := 4553;
    D.Invoke(D.Target(2),1);
    Exit;
  B4553:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+14)];
    v7 := Ord(v4 < v6);
    if v7=0 then begin D.Step(4584); goto B4584 end else begin D.Step(4564); goto B4564 end;
  B4564:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+64);
    D.ResultWord(v2);
    PC := 4570;
    D.Invoke(D.Target(2),1);
    Exit;
  B4570:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(4584); goto B4584 end;
  B4576:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4580;
    D.Invoke(D.Target(2),1);
    Exit;
  B4580:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(4584); goto B4584 end;
  B4584:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4514); goto B4514 end;
  B4589:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(4607); goto B4607 end else begin D.Step(4596); goto B4596 end;
  B4596:
    D.ResultWord(32);
    PC := 4601;
    D.Invoke(D.Target(2),1);
    Exit;
  B4601:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(4589); goto B4589 end;
  B4607:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    PC := 4613;
    D.Enter(57,v3);
    Exit;
  B4613:
    D.ResultWord(1);
    PC := 4617;
    D.Invoke(D.Target(2),27);
    Exit;
  B4617:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B4618, B4624;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4618: goto B4618;
      4624: goto B4624;
    else D.Trap('invalid continuation') end;
  B4618:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4624;
    D.Enter(61,v3);
    Exit;
  B4624:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B4625, B4632;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4625: goto B4625;
      4632: goto B4632;
    else D.Trap('invalid continuation') end;
  B4625:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4632;
    D.Enter(61,v5);
    Exit;
  B4632:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B4633, B4643, B4649, B4652;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4633: goto B4633;
      4643: goto B4643;
      4649: goto B4649;
      4652: goto B4652;
    else D.Trap('invalid continuation') end;
  B4633:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+10)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    if v4=0 then begin D.Step(4649); goto B4649 end else begin D.Step(4643); goto B4643 end;
  B4643:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+11)] := 0;
    v2 := D.Words[D.Check(D.Frame^)];
    PC := 4649;
    D.Enter(62,v2);
    Exit;
  B4649:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 4652;
    D.Enter(57,v1);
    Exit;
  B4652:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B4653, B4657, B4661, B4669, B4686, B4699, B4737, B4742, B4746;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      4653: goto B4653;
      4657: goto B4657;
      4661: goto B4661;
      4669: goto B4669;
      4686: goto B4686;
      4699: goto B4699;
      4737: goto B4737;
      4742: goto B4742;
      4746: goto B4746;
    else D.Trap('invalid continuation') end;
  B4653:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=0 then begin D.Step(4669); goto B4669 end else begin D.Step(4657); goto B4657 end;
  B4657:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(4669); goto B4669 end else begin D.Step(4661); goto B4661 end;
  B4661:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    D.Words[D.Check(Int64(v2)+10)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    PC := 4669;
    D.Enter(62,v4);
    Exit;
  B4669:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(Int64(v1)+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(Int64(v8)+15)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(v10)];
    v12 := D.Words[D.Check(Int64(v11)+16)];
    v13 := Ord(v9 < v12);
    if v13=0 then begin D.Step(4699); goto B4699 end else begin D.Step(4686); goto B4686 end;
  B4686:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    D.Words[D.Check(Int64(v2)+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(v6)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    D.Words[D.Check(Int64(v7)+10)] := v9;
    begin D.Step(4742); goto B4742 end;
  B4699:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(Int64(v2)+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := LongInt(Int64(v10) - (1));
    D.Words[D.Check(Int64(v8)+10)] := v11;
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(v12)];
    v14 := LongInt(Int64(v13) - (2));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(v16)];
    v18 := D.Words[D.Check(Int64(v17)+9)];
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(v19)];
    v21 := LongInt(Int64(v20) - (3));
    v22 := D.Words[D.Check(Int64(v21)+0)];
    if (v18<0) or (v18>v22) then D.Trap('range');
    v23 := D.Bytes[D.ByteIndex(v15,v18)];
    v24 := v23 and (127);
    v25 := Ord(v24 < 32);
    if v25=0 then begin D.Step(4742); goto B4742 end else begin D.Step(4737); goto B4737 end;
  B4737:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := LongInt(Int64(v2) + (10));
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(4742); goto B4742 end;
  B4742:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    PC := 4746;
    D.Enter(57,v2);
    Exit;
  B4746:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B4747, B4756, B4768, B4771, B4774, B4777, B4778, B4786, B4791, B4796, B4803, B4830, B4838, B4840, B4841, B4849, B4867, B4870, B4871, B4874, B4875, B4884, B4885, B4893, B4895, B4896;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      4747: goto B4747;
      4756: goto B4756;
      4768: goto B4768;
      4771: goto B4771;
      4774: goto B4774;
      4777: goto B4777;
      4778: goto B4778;
      4786: goto B4786;
      4791: goto B4791;
      4796: goto B4796;
      4803: goto B4803;
      4830: goto B4830;
      4838: goto B4838;
      4840: goto B4840;
      4841: goto B4841;
      4849: goto B4849;
      4867: goto B4867;
      4870: goto B4870;
      4871: goto B4871;
      4874: goto B4874;
      4875: goto B4875;
      4884: goto B4884;
      4885: goto B4885;
      4893: goto B4893;
      4895: goto B4895;
      4896: goto B4896;
    else D.Trap('invalid continuation') end;
  B4747:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(4778); goto B4778 end else begin D.Step(4756); goto B4756 end;
  B4756:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+10)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v3)+11)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=0 then begin D.Step(4774); goto B4774 end else begin D.Step(4768); goto B4768 end;
  B4768:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4774); goto B4774 end else begin D.Step(4771); goto B4771 end;
  B4771:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 4774;
    D.Enter(62,v1);
    Exit;
  B4774:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 4777;
    D.Enter(57,v1);
    Exit;
  B4777:
    D.ReturnFrame();
    Exit;
  B4778:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(4791); goto B4791 end else begin D.Step(4786); goto B4786 end;
  B4786:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(4796); goto B4796 end;
  B4791:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(4796); goto B4796 end;
  B4796:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(4803); goto B4803 end;
  B4803:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (3));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if (v4<0) or (v4>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v3,v4)];
    v9 := v8 and (127);
    v10 := Ord(v9 < 32);
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := LongInt(Int64(1) + (v11));
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := Ord(v13 < v14);
    if v15=0 then begin D.Step(4885); goto B4885 end else begin D.Step(4830); goto B4830 end;
  B4830:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(4841); goto B4841 end else begin D.Step(4838); goto B4838 end;
  B4838:
    PC := 4840;
    D.Enter(66,D.Frame^);
    Exit;
  B4840:
    D.ReturnFrame();
    Exit;
  B4841:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(4875); goto B4875 end else begin D.Step(4849); goto B4849 end;
  B4849:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(Int64(v1)+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+15)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(Int64(v5)+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v9)+10)] := 0;
    v10 := D.Words[D.Check(D.Frame^+4)];
    if v10=0 then begin D.Step(4871); goto B4871 end else begin D.Step(4867); goto B4867 end;
  B4867:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 4870;
    D.Enter(62,v1);
    Exit;
  B4870:
    D.ReturnFrame();
    Exit;
  B4871:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 4874;
    D.Enter(57,v1);
    Exit;
  B4874:
    D.ReturnFrame();
    Exit;
  B4875:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+11)] := v3;
    D.Words[D.Check(D.Frame^+5)] := 1;
    PC := 4884;
    D.Enter(66,D.Frame^);
    Exit;
  B4884:
    D.ReturnFrame();
    Exit;
  B4885:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4896); goto B4896 end else begin D.Step(4893); goto B4893 end;
  B4893:
    PC := 4895;
    D.Enter(66,D.Frame^);
    Exit;
  B4895:
    D.ReturnFrame();
    Exit;
  B4896:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(4803); goto B4803 end;
  end;
  procedure Routine67;
  label B4901, B4912, B4915, B4916, B4923, B4932, B4947, B4952, B4963, B4967, B4970, B4974, B4975, B4980, B4983, B4984, B4990, B4999, B5006, B5010, B5013, B5017, B5021, B5025, B5026, B5035, B5038, B5045, B5047, B5051, B5052, B5061, B5067, B5070, B5076, B5080;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4901: goto B4901;
      4912: goto B4912;
      4915: goto B4915;
      4916: goto B4916;
      4923: goto B4923;
      4932: goto B4932;
      4947: goto B4947;
      4952: goto B4952;
      4963: goto B4963;
      4967: goto B4967;
      4970: goto B4970;
      4974: goto B4974;
      4975: goto B4975;
      4980: goto B4980;
      4983: goto B4983;
      4984: goto B4984;
      4990: goto B4990;
      4999: goto B4999;
      5006: goto B5006;
      5010: goto B5010;
      5013: goto B5013;
      5017: goto B5017;
      5021: goto B5021;
      5025: goto B5025;
      5026: goto B5026;
      5035: goto B5035;
      5038: goto B5038;
      5045: goto B5045;
      5047: goto B5047;
      5051: goto B5051;
      5052: goto B5052;
      5061: goto B5061;
      5067: goto B5067;
      5070: goto B5070;
      5076: goto B5076;
      5080: goto B5080;
    else D.Trap('invalid continuation') end;
  B4901:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+16)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(4916); goto B4916 end else begin D.Step(4912); goto B4912 end;
  B4912:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 4915;
    D.Enter(55,v1);
    Exit;
  B4915:
    D.ReturnFrame();
    Exit;
  B4916:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := Ord(v2 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4947); goto B4947 end end else begin D.Step(4923); goto B4923 end;
  B4923:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.ResultWord(0); begin D.Step(4947); goto B4947 end end else begin D.Step(4932); goto B4932 end;
  B4932:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v5<0) or (v5>v8) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v3,v5)];
    v10 := Ord(v9 = 32);
    D.ResultWord(v10);
    begin D.Step(4947); goto B4947 end;
  B4947:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 4952;
    D.Enter(54,v3);
    Exit;
  B4952:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (127);
    v3 := Ord(v2 < 32);
    D.Words[D.Check(D.Frame^+5)] := v3;
    if v3=0 then begin D.Step(4967); goto B4967 end else begin D.Step(4963); goto B4963 end;
  B4963:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+17);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(4967); goto B4967 end;
  B4967:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(4975); goto B4975 end else begin D.Step(4970); goto B4970 end;
  B4970:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 4974;
    D.Enter(59,v2);
    Exit;
  B4974:
    D.ReturnFrame();
    Exit;
  B4975:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    if v2=0 then begin D.Step(4984); goto B4984 end else begin D.Step(4980); goto B4980 end;
  B4980:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 4983;
    D.Enter(63,v1);
    Exit;
  B4983:
    D.ReturnFrame();
    Exit;
  B4984:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5026); goto B5026 end else begin D.Step(4990); goto B4990 end;
  B4990:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord(v2 < v5);
    if v6=0 then begin D.Step(5017); goto B5017 end else begin D.Step(4999); goto B4999 end;
  B4999:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 5006;
    D.Enter(56,v4);
    Exit;
  B5006:
    D.ResultWord(1);
    PC := 5010;
    D.Invoke(D.Target(2),25);
    Exit;
  B5010:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5013;
    D.Enter(57,v1);
    Exit;
  B5013:
    D.ResultWord(1);
    PC := 5017;
    D.Invoke(D.Target(2),23);
    Exit;
  B5017:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5021;
    D.Invoke(D.Target(2),1);
    Exit;
  B5021:
    D.ResultWord(1);
    PC := 5025;
    D.Invoke(D.Target(2),20);
    Exit;
  B5025:
    D.ReturnFrame();
    Exit;
  B5026:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord(v2 = v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(5045); goto B5045 end end else begin D.Step(5035); goto B5035 end;
  B5035:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(5052); goto B5052 end else begin D.Step(5038); goto B5038 end;
  B5038:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := Ord(v2 = v5);
    D.ResultWord(v6);
    begin D.Step(5045); goto B5045 end;
  B5045:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5052); goto B5052 end else begin D.Step(5047); goto B5047 end;
  B5047:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 5051;
    D.Enter(59,v2);
    Exit;
  B5051:
    D.ReturnFrame();
    Exit;
  B5052:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v5);
    PC := 5061;
    D.Enter(56,v6);
    Exit;
  B5061:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(1) + (v1));
    D.ResultWord(v2);
    PC := 5067;
    D.Invoke(D.Target(2),25);
    Exit;
  B5067:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5070;
    D.Enter(57,v1);
    Exit;
  B5070:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(1) + (v1));
    D.ResultWord(v2);
    PC := 5076;
    D.Invoke(D.Target(2),23);
    Exit;
  B5076:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 5080;
    D.Enter(59,v2);
    Exit;
  B5080:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B5081, B5090, B5093, B5094, B5100, B5106, B5109, B5116, B5121, B5125, B5126, B5130, B5137, B5141, B5153, B5173, B5176, B5180, B5183, B5184, B5206, B5210, B5213, B5220, B5224, B5225, B5228;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      5081: goto B5081;
      5090: goto B5090;
      5093: goto B5093;
      5094: goto B5094;
      5100: goto B5100;
      5106: goto B5106;
      5109: goto B5109;
      5116: goto B5116;
      5121: goto B5121;
      5125: goto B5125;
      5126: goto B5126;
      5130: goto B5130;
      5137: goto B5137;
      5141: goto B5141;
      5153: goto B5153;
      5173: goto B5173;
      5176: goto B5176;
      5180: goto B5180;
      5183: goto B5183;
      5184: goto B5184;
      5206: goto B5206;
      5210: goto B5210;
      5213: goto B5213;
      5220: goto B5220;
      5224: goto B5224;
      5225: goto B5225;
      5228: goto B5228;
    else D.Trap('invalid continuation') end;
  B5081:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(5094); goto B5094 end else begin D.Step(5090); goto B5090 end;
  B5090:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5093;
    D.Enter(55,v1);
    Exit;
  B5093:
    D.ReturnFrame();
    Exit;
  B5094:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5184); goto B5184 end else begin D.Step(5100); goto B5100 end;
  B5100:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5184); goto B5184 end else begin D.Step(5106); goto B5106 end;
  B5106:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5109;
    D.Enter(53,v1);
    Exit;
  B5109:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(5126); goto B5126 end else begin D.Step(5116); goto B5116 end;
  B5116:
    D.ResultWord(32);
    PC := 5121;
    D.Invoke(D.Target(2),1);
    Exit;
  B5121:
    D.ResultWord(1);
    PC := 5125;
    D.Invoke(D.Target(2),20);
    Exit;
  B5125:
    D.ReturnFrame();
    Exit;
  B5126:
    D.ResultWord(1);
    PC := 5130;
    D.Invoke(D.Target(2),25);
    Exit;
  B5130:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 5137;
    D.Enter(56,v4);
    Exit;
  B5137:
    D.ResultWord(1);
    PC := 5141;
    D.Invoke(D.Target(2),23);
    Exit;
  B5141:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+15)];
    v9 := Ord(v6 < v8);
    if v9=0 then begin D.Step(5173); goto B5173 end else begin D.Step(5153); goto B5153 end;
  B5153:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+14)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := LongInt(Int64(v8) - (1));
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) - (3));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    if (v9<0) or (v9>v12) then D.Trap('range');
    v13 := D.Bytes[D.ByteIndex(v3,v9)];
    D.Words[D.Check(D.Frame^+5)] := v13;
    begin D.Step(5176); goto B5176 end;
  B5173:
    D.Words[D.Check(D.Frame^+5)] := 32;
    begin D.Step(5176); goto B5176 end;
  B5176:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5180;
    D.Invoke(D.Target(2),1);
    Exit;
  B5180:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5183;
    D.Enter(57,v1);
    Exit;
  B5183:
    D.ReturnFrame();
    Exit;
  B5184:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v5<0) or (v5>v8) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v3,v5)];
    v10 := v9 and (127);
    v11 := Ord(v10 < 32);
    D.Words[D.Check(D.Frame^+4)] := v11;
    if v11=0 then begin D.Step(5210); goto B5210 end else begin D.Step(5206); goto B5206 end;
  B5206:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+17);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(5210); goto B5210 end;
  B5210:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5213;
    D.Enter(53,v1);
    Exit;
  B5213:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(5225); goto B5225 end else begin D.Step(5220); goto B5220 end;
  B5220:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 5224;
    D.Enter(60,v2);
    Exit;
  B5224:
    D.ReturnFrame();
    Exit;
  B5225:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5228;
    D.Enter(63,v1);
    Exit;
  B5228:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B5229, B5236, B5244, B5246, B5249, B5250, B5262, B5265, B5274, B5301, B5302, B5308, B5319, B5323, B5327, B5331, B5346, B5349, B5350, B5379, B5385, B5392, B5396, B5400, B5404, B5406, B5413, B5417, B5421, B5425, B5440, B5443;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      5229: goto B5229;
      5236: goto B5236;
      5244: goto B5244;
      5246: goto B5246;
      5249: goto B5249;
      5250: goto B5250;
      5262: goto B5262;
      5265: goto B5265;
      5274: goto B5274;
      5301: goto B5301;
      5302: goto B5302;
      5308: goto B5308;
      5319: goto B5319;
      5323: goto B5323;
      5327: goto B5327;
      5331: goto B5331;
      5346: goto B5346;
      5349: goto B5349;
      5350: goto B5350;
      5379: goto B5379;
      5385: goto B5385;
      5392: goto B5392;
      5396: goto B5396;
      5400: goto B5400;
      5404: goto B5404;
      5406: goto B5406;
      5413: goto B5413;
      5417: goto B5417;
      5421: goto B5421;
      5425: goto B5425;
      5440: goto B5440;
      5443: goto B5443;
    else D.Trap('invalid continuation') end;
  B5229:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5244); goto B5244 end end else begin D.Step(5236); goto B5236 end;
  B5236:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+13)];
    v8 := Ord(v5 >= v7);
    D.ResultWord(v8);
    begin D.Step(5244); goto B5244 end;
  B5244:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5250); goto B5250 end else begin D.Step(5246); goto B5246 end;
  B5246:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5249;
    D.Enter(57,v1);
    Exit;
  B5249:
    D.ReturnFrame();
    Exit;
  B5250:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+13)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := Ord(v5 <> v8);
    if v9=0 then begin D.Step(5265); goto B5265 end else begin D.Step(5262); goto B5262 end;
  B5262:
    D.Trap('TRAP 72');
    Exit;
  B5265:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+22)];
    if v4=0 then begin D.Step(5302); goto B5302 end else begin D.Step(5274); goto B5274 end;
  B5274:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) - (3));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    if (v7<0) or (v7>v10) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v5,v7)];
    v12 := v11 and (127);
    v13 := Ord(v12 < 32);
    v14 := LongInt(Int64(1) + (v13));
    Inc(D.Words[D.Check(v2)],v14);
    v15 := D.Words[D.Check(D.Frame^)];
    PC := 5301;
    D.Enter(62,v15);
    Exit;
  B5301:
    D.ReturnFrame();
    Exit;
  B5302:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5350); goto B5350 end else begin D.Step(5308); goto B5308 end;
  B5308:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v5);
    PC := 5319;
    D.Enter(56,v6);
    Exit;
  B5319:
    D.ResultWord(1);
    PC := 5323;
    D.Invoke(D.Target(2),25);
    Exit;
  B5323:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 5327;
    D.Enter(56,v1);
    Exit;
  B5327:
    D.ResultWord(1);
    PC := 5331;
    D.Invoke(D.Target(2),23);
    Exit;
  B5331:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v5<0) or (v5>v8) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v3,v5)];
    D.ResultWord(v9);
    PC := 5346;
    D.Invoke(D.Target(2),1);
    Exit;
  B5346:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5349;
    D.Enter(57,v1);
    Exit;
  B5349:
    D.ReturnFrame();
    Exit;
  B5350:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v5<0) or (v5>v8) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v3,v5)];
    v10 := v9 and (127);
    v11 := Ord(v10 < 32);
    D.Words[D.Check(D.Frame^+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := LongInt(Int64(v12) + (10));
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := LongInt(Int64(1) + (v14));
    Inc(D.Words[D.Check(v13)],v15);
    v16 := D.Words[D.Check(D.Frame^+4)];
    if v16=0 then begin D.Step(5406); goto B5406 end else begin D.Step(5379); goto B5379 end;
  B5379:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(5406); goto B5406 end else begin D.Step(5385); goto B5385 end;
  B5385:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 5392;
    D.Enter(56,v4);
    Exit;
  B5392:
    D.ResultWord(2);
    PC := 5396;
    D.Invoke(D.Target(2),25);
    Exit;
  B5396:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 5400;
    D.Enter(56,v1);
    Exit;
  B5400:
    D.ResultWord(2);
    PC := 5404;
    D.Invoke(D.Target(2),23);
    Exit;
  B5404:
    begin D.Step(5425); goto B5425 end;
  B5406:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 5413;
    D.Enter(56,v4);
    Exit;
  B5413:
    D.ResultWord(1);
    PC := 5417;
    D.Invoke(D.Target(2),25);
    Exit;
  B5417:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 5421;
    D.Enter(56,v1);
    Exit;
  B5421:
    D.ResultWord(1);
    PC := 5425;
    D.Invoke(D.Target(2),23);
    Exit;
  B5425:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v5<0) or (v5>v8) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v3,v5)];
    v10 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v9);
    PC := 5440;
    D.Enter(59,v10);
    Exit;
  B5440:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5443;
    D.Enter(57,v1);
    Exit;
  B5443:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B5444, B5451, B5454, B5455, B5485, B5489, B5494, B5502, B5504, B5510, B5511, B5514;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      5444: goto B5444;
      5451: goto B5451;
      5454: goto B5454;
      5455: goto B5455;
      5485: goto B5485;
      5489: goto B5489;
      5494: goto B5494;
      5502: goto B5502;
      5504: goto B5504;
      5510: goto B5510;
      5511: goto B5511;
      5514: goto B5514;
    else D.Trap('invalid continuation') end;
  B5444:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5455); goto B5455 end else begin D.Step(5451); goto B5451 end;
  B5451:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5454;
    D.Enter(55,v1);
    Exit;
  B5454:
    D.ReturnFrame();
    Exit;
  B5455:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) - (3));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    if (v7<0) or (v7>v10) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v5,v7)];
    v12 := v11 and (127);
    v13 := Ord(v12 < 32);
    D.Words[D.Check(D.Frame^+4)] := v13;
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := LongInt(Int64(v14) + (10));
    Dec(D.Words[D.Check(v15)],1);
    v16 := D.Words[D.Check(D.Frame^+4)];
    if v16=0 then begin D.Step(5489); goto B5489 end else begin D.Step(5485); goto B5485 end;
  B5485:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(5489); goto B5489 end;
  B5489:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5502); goto B5502 end end else begin D.Step(5494); goto B5494 end;
  B5494:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+13)];
    v8 := Ord(v5 >= v7);
    D.ResultWord(v8);
    begin D.Step(5502); goto B5502 end;
  B5502:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5511); goto B5511 end else begin D.Step(5504); goto B5504 end;
  B5504:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(1) + (v1));
    D.ResultWord(v2);
    PC := 5510;
    D.Invoke(D.Target(2),20);
    Exit;
  B5510:
    D.ReturnFrame();
    Exit;
  B5511:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5514;
    D.Enter(69,v1);
    Exit;
  B5514:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B5515, B5532, B5561;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      5515: goto B5515;
      5532: goto B5532;
      5561: goto B5561;
    else D.Trap('invalid continuation') end;
  B5515:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v2 <= v5);
    if v6=0 then begin D.Step(5561); goto B5561 end else begin D.Step(5532); goto B5532 end;
  B5532:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v5<0) or (v5>v8) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v4,v5)];
    v10 := v9 and (127);
    v11 := Ord(v10 < 32);
    Inc(D.Words[D.Check(v1)],v11);
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+4)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(5532); goto B5532 end else begin D.Step(5561); goto B5561 end;
  B5561:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := LongInt(Int64(v5) - (v7));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+14)];
    v13 := Ord(v10 <= v12);
    D.ResultWord(v13);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B5576, B5584, B5587, B5617, B5623, B5653, B5661;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      5576: goto B5576;
      5584: goto B5584;
      5587: goto B5587;
      5617: goto B5617;
      5623: goto B5623;
      5653: goto B5653;
      5661: goto B5661;
    else D.Trap('invalid continuation') end;
  B5576:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(5587); goto B5587 end else begin D.Step(5584); goto B5584 end;
  B5584:
    D.Trap('TRAP 72');
    Exit;
  B5587:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v5<0) or (v5>v8) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v3,v5)];
    v10 := v9 and (127);
    v11 := Ord(v10 < 32);
    v12 := LongInt(Int64(1) + (v11));
    D.Words[D.Check(D.Frame^+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+10)];
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+12)];
    v17 := LongInt(Int64(v14) - (v16));
    v18 := Ord(v12 >= v17);
    if v18=0 then begin D.Step(5623); goto B5623 end else begin D.Step(5617); goto B5617 end;
  B5617:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(5653); goto B5653 end;
  B5623:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) - (3));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    if (v7<0) or (v7>v10) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v4,v7)];
    v12 := v11 and (127);
    v13 := Ord(v12 < 32);
    v14 := LongInt(Int64(1) + (v13));
    Inc(D.Words[D.Check(v1)],v14);
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := LongInt(Int64(v15) + (11));
    Inc(D.Words[D.Check(v16)],2);
    begin D.Step(5653); goto B5653 end;
  B5653:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^)];
    PC := 5661;
    D.Enter(62,v4);
    Exit;
  B5661:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B5662, B5669, B5678, B5680, B5683, B5684, B5696, B5700, B5707, B5711, B5723, B5743, B5745, B5750, B5753;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      5662: goto B5662;
      5669: goto B5669;
      5678: goto B5678;
      5680: goto B5680;
      5683: goto B5683;
      5684: goto B5684;
      5696: goto B5696;
      5700: goto B5700;
      5707: goto B5707;
      5711: goto B5711;
      5723: goto B5723;
      5743: goto B5743;
      5745: goto B5745;
      5750: goto B5750;
      5753: goto B5753;
    else D.Trap('invalid continuation') end;
  B5662:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := Ord(v2 <= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(5678); goto B5678 end end else begin D.Step(5669); goto B5669 end;
  B5669:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+14)];
    v8 := Ord(v5 <= v7);
    D.ResultWord(v8);
    begin D.Step(5678); goto B5678 end;
  B5678:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5684); goto B5684 end else begin D.Step(5680); goto B5680 end;
  B5680:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5683;
    D.Enter(57,v1);
    Exit;
  B5683:
    D.ReturnFrame();
    Exit;
  B5684:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (10));
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 5696;
    D.Enter(56,v5);
    Exit;
  B5696:
    D.ResultWord(1);
    PC := 5700;
    D.Invoke(D.Target(2),25);
    Exit;
  B5700:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 5707;
    D.Enter(56,v4);
    Exit;
  B5707:
    D.ResultWord(1);
    PC := 5711;
    D.Invoke(D.Target(2),23);
    Exit;
  B5711:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+15)];
    v9 := Ord(v6 < v8);
    if v9=0 then begin D.Step(5745); goto B5745 end else begin D.Step(5723); goto B5723 end;
  B5723:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+14)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := LongInt(Int64(v8) - (1));
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) - (3));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    if (v9<0) or (v9>v12) then D.Trap('range');
    v13 := D.Bytes[D.ByteIndex(v3,v9)];
    D.ResultWord(v13);
    PC := 5743;
    D.Invoke(D.Target(2),1);
    Exit;
  B5743:
    begin D.Step(5750); goto B5750 end;
  B5745:
    D.ResultWord(32);
    PC := 5750;
    D.Invoke(D.Target(2),1);
    Exit;
  B5750:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5753;
    D.Enter(57,v1);
    Exit;
  B5753:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B5754, B5762, B5771, B5774, B5775, B5782, B5797, B5806, B5808, B5812, B5813, B5816, B5817, B5843, B5846;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      5754: goto B5754;
      5762: goto B5762;
      5771: goto B5771;
      5774: goto B5774;
      5775: goto B5775;
      5782: goto B5782;
      5797: goto B5797;
      5806: goto B5806;
      5808: goto B5808;
      5812: goto B5812;
      5813: goto B5813;
      5816: goto B5816;
      5817: goto B5817;
      5843: goto B5843;
      5846: goto B5846;
    else D.Trap('invalid continuation') end;
  B5754:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(5775); goto B5775 end else begin D.Step(5762); goto B5762 end;
  B5762:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord(v2 >= v5);
    if v6=0 then begin D.Step(5775); goto B5775 end else begin D.Step(5771); goto B5771 end;
  B5771:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5774;
    D.Enter(55,v1);
    Exit;
  B5774:
    D.ReturnFrame();
    Exit;
  B5775:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(5817); goto B5817 end else begin D.Step(5782); goto B5782 end;
  B5782:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (10));
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+12)];
    v9 := Ord(v6 <= v8);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(5806); goto B5806 end end else begin D.Step(5797); goto B5797 end;
  B5797:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+14)];
    v8 := Ord(v5 <= v7);
    D.ResultWord(v8);
    begin D.Step(5806); goto B5806 end;
  B5806:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5813); goto B5813 end else begin D.Step(5808); goto B5808 end;
  B5808:
    D.ResultWord(1);
    PC := 5812;
    D.Invoke(D.Target(2),22);
    Exit;
  B5812:
    D.ReturnFrame();
    Exit;
  B5813:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5816;
    D.Enter(73,v1);
    Exit;
  B5816:
    D.ReturnFrame();
    Exit;
  B5817:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v5<0) or (v5>v8) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v5)] := Byte(32);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) + (15));
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+15)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+16)];
    v15 := Ord(v12 < v14);
    if v15=0 then begin D.Step(5846); goto B5846 end else begin D.Step(5843); goto B5843 end;
  B5843:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5846;
    D.Enter(74,v1);
    Exit;
  B5846:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B5847, B5857, B5866, B5869, B5870, B5876, B5882, B5885, B5886, B5893, B5930, B5933, B5935, B5941, B5942, B5945, B5946, B5972, B5975;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      5847: goto B5847;
      5857: goto B5857;
      5866: goto B5866;
      5869: goto B5869;
      5870: goto B5870;
      5876: goto B5876;
      5882: goto B5882;
      5885: goto B5885;
      5886: goto B5886;
      5893: goto B5893;
      5930: goto B5930;
      5933: goto B5933;
      5935: goto B5935;
      5941: goto B5941;
      5942: goto B5942;
      5945: goto B5945;
      5946: goto B5946;
      5972: goto B5972;
      5975: goto B5975;
    else D.Trap('invalid continuation') end;
  B5847:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(5870); goto B5870 end else begin D.Step(5857); goto B5857 end;
  B5857:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord(v2 >= v5);
    if v6=0 then begin D.Step(5870); goto B5870 end else begin D.Step(5866); goto B5866 end;
  B5866:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5869;
    D.Enter(55,v1);
    Exit;
  B5869:
    D.ReturnFrame();
    Exit;
  B5870:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5886); goto B5886 end else begin D.Step(5876); goto B5876 end;
  B5876:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5886); goto B5886 end else begin D.Step(5882); goto B5882 end;
  B5882:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5885;
    D.Enter(74,v1);
    Exit;
  B5885:
    D.ReturnFrame();
    Exit;
  B5886:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(5946); goto B5946 end else begin D.Step(5893); goto B5893 end;
  B5893:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v5<0) or (v5>v8) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v3,v5)];
    v10 := v9 and (127);
    v11 := Ord(v10 < 32);
    D.Words[D.Check(D.Frame^+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := LongInt(Int64(v12) + (9));
    Inc(D.Words[D.Check(v13)],1);
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := LongInt(Int64(v14) + (10));
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Int64(1) + (v16));
    Inc(D.Words[D.Check(v15)],v17);
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := D.Words[D.Check(Int64(v18)+10)];
    v20 := D.Words[D.Check(D.Frame^)];
    v21 := D.Words[D.Check(Int64(v20)+12)];
    v22 := Ord(v19 <= v21);
    if v22<>0 then begin D.ResultWord(1); begin D.Step(5933); goto B5933 end end else begin D.Step(5930); goto B5930 end;
  B5930:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5933;
    D.Enter(71,v1);
    Exit;
  B5933:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5942); goto B5942 end else begin D.Step(5935); goto B5935 end;
  B5935:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(1) + (v1));
    D.ResultWord(v2);
    PC := 5941;
    D.Invoke(D.Target(2),22);
    Exit;
  B5941:
    D.ReturnFrame();
    Exit;
  B5942:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5945;
    D.Enter(72,v1);
    Exit;
  B5945:
    D.ReturnFrame();
    Exit;
  B5946:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v5<0) or (v5>v8) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v5)] := Byte(32);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) + (15));
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+15)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+16)];
    v15 := Ord(v12 < v14);
    if v15=0 then begin D.Step(5975); goto B5975 end else begin D.Step(5972); goto B5972 end;
  B5972:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5975;
    D.Enter(75,v1);
    Exit;
  B5975:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B5976, B5980, B5983, B5989, B5992, B5994, B5997, B6003, B6013, B6016, B6018;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5976: goto B5976;
      5980: goto B5980;
      5983: goto B5983;
      5989: goto B5989;
      5992: goto B5992;
      5994: goto B5994;
      5997: goto B5997;
      6003: goto B6003;
      6013: goto B6013;
      6016: goto B6016;
      6018: goto B6018;
    else D.Trap('invalid continuation') end;
  B5976:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(5994); goto B5994 end else begin D.Step(5980); goto B5980 end;
  B5980:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5983;
    D.Enter(70,v1);
    Exit;
  B5983:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := v2 and (7);
    if v3=0 then begin D.Step(6018); goto B6018 end else begin D.Step(5989); goto B5989 end;
  B5989:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5992;
    D.Enter(70,v1);
    Exit;
  B5992:
    begin D.Step(5983); goto B5983 end;
  B5994:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5997;
    D.Enter(75,v1);
    Exit;
  B5997:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := v2 and (7);
    if v3=0 then begin D.Step(6018); goto B6018 end else begin D.Step(6003); goto B6003 end;
  B6003:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord(v2 < v5);
    if v6=0 then begin D.Step(6018); goto B6018 end else begin D.Step(6013); goto B6013 end;
  B6013:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 6016;
    D.Enter(75,v1);
    Exit;
  B6016:
    begin D.Step(5997); goto B5997 end;
  B6018:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B6019, B6028, B6043, B6045, B6046, B6049, B6055, B6071, B6076, B6088, B6124, B6135;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      6019: goto B6019;
      6028: goto B6028;
      6043: goto B6043;
      6045: goto B6045;
      6046: goto B6046;
      6049: goto B6049;
      6055: goto B6055;
      6071: goto B6071;
      6076: goto B6076;
      6088: goto B6088;
      6124: goto B6124;
      6135: goto B6135;
    else D.Trap('invalid continuation') end;
  B6019:
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := Ord(v2 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(6043); goto B6043 end end else begin D.Step(6028); goto B6028 end;
  B6028:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v5<0) or (v5>v8) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v3,v5)];
    v10 := Ord(v9 <> 32);
    D.ResultWord(v10);
    begin D.Step(6043); goto B6043 end;
  B6043:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6046); goto B6046 end else begin D.Step(6045); goto B6045 end;
  B6045:
    D.ReturnFrame();
    Exit;
  B6046:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(6049); goto B6049 end;
  B6049:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(6076); goto B6076 end else begin D.Step(6055); goto B6055 end;
  B6055:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (3));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if (v4<0) or (v4>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v3,v4)];
    v9 := Ord(v8 = 32);
    if v9=0 then begin D.Step(6076); goto B6076 end else begin D.Step(6071); goto B6071 end;
  B6071:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(6049); goto B6049 end;
  B6076:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(6124); goto B6124 end else begin D.Step(6088); goto B6088 end;
  B6088:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) - (3));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    if (v9<0) or (v9>v12) then D.Trap('range');
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := LongInt(Int64(v13) - (2));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := LongInt(Int64(v17) - (3));
    v19 := D.Words[D.Check(Int64(v18)+0)];
    if (v16<0) or (v16>v19) then D.Trap('range');
    v20 := D.Bytes[D.ByteIndex(v15,v16)];
    D.Bytes[D.ByteIndex(v3,v9)] := Byte(v20);
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := LongInt(Int64(v21) + (1));
    D.Words[D.Check(D.Frame^+5)] := v22;
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := Ord(v22 > v23);
    if v24=0 then begin D.Step(6088); goto B6088 end else begin D.Step(6124); goto B6124 end;
  B6124:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (15));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := LongInt(Int64(v3) - (v5));
    Dec(D.Words[D.Check(v2)],v6);
    v7 := D.Words[D.Check(D.Frame^)];
    PC := 6135;
    D.Enter(63,v7);
    Exit;
  B6135:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B6136, B6140, B6146, B6162, B6167, B6173, B6177, B6179, B6180, B6186, B6189, B6190, B6203, B6206, B6207, B6225, B6230, B6239, B6252;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6136: goto B6136;
      6140: goto B6140;
      6146: goto B6146;
      6162: goto B6162;
      6167: goto B6167;
      6173: goto B6173;
      6177: goto B6177;
      6179: goto B6179;
      6180: goto B6180;
      6186: goto B6186;
      6189: goto B6189;
      6190: goto B6190;
      6203: goto B6203;
      6206: goto B6206;
      6207: goto B6207;
      6225: goto B6225;
      6230: goto B6230;
      6239: goto B6239;
      6252: goto B6252;
    else D.Trap('invalid continuation') end;
  B6136:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(6140); goto B6140 end;
  B6140:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(6167); goto B6167 end else begin D.Step(6146); goto B6146 end;
  B6146:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (3));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if (v4<0) or (v4>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v3,v4)];
    v9 := Ord(v8 = 32);
    if v9=0 then begin D.Step(6167); goto B6167 end else begin D.Step(6162); goto B6162 end;
  B6162:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(6140); goto B6140 end;
  B6167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := Ord(v1 = v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(6177); goto B6177 end end else begin D.Step(6173); goto B6173 end;
  B6173:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v1 = v3);
    D.ResultWord(v4);
    begin D.Step(6177); goto B6177 end;
  B6177:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6180); goto B6180 end else begin D.Step(6179); goto B6179 end;
  B6179:
    D.ReturnFrame();
    Exit;
  B6180:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(6190); goto B6190 end else begin D.Step(6186); goto B6186 end;
  B6186:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 6189;
    D.Enter(77,v1);
    Exit;
  B6189:
    D.ReturnFrame();
    Exit;
  B6190:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+16)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+15)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := Ord(v4 > v9);
    if v10=0 then begin D.Step(6207); goto B6207 end else begin D.Step(6203); goto B6203 end;
  B6203:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 6206;
    D.Enter(55,v1);
    Exit;
  B6206:
    D.ReturnFrame();
    Exit;
  B6207:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+9)] := v4;
    D.Words[D.Check(D.Frame^+5)] := 1;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := Ord(v8 >= 1);
    if v9=0 then begin D.Step(6239); goto B6239 end else begin D.Step(6225); goto B6225 end;
  B6225:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(32);
    PC := 6230;
    D.Enter(54,v1);
    Exit;
  B6230:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6225); goto B6225 end else begin D.Step(6239); goto B6239 end;
  B6239:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(Int64(v3)+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    PC := 6252;
    D.Enter(62,v9);
    Exit;
  B6252:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B6253, B6260, B6265, B6267, B6271, B6280, B6289, B6296, B6300, B6303, B6307, B6309, B6322, B6326, B6341, B6350, B6352, B6353, B6365, B6369, B6376, B6380, B6392, B6412, B6414, B6419, B6422;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      6253: goto B6253;
      6260: goto B6260;
      6265: goto B6265;
      6267: goto B6267;
      6271: goto B6271;
      6280: goto B6280;
      6289: goto B6289;
      6296: goto B6296;
      6300: goto B6300;
      6303: goto B6303;
      6307: goto B6307;
      6309: goto B6309;
      6322: goto B6322;
      6326: goto B6326;
      6341: goto B6341;
      6350: goto B6350;
      6352: goto B6352;
      6353: goto B6353;
      6365: goto B6365;
      6369: goto B6369;
      6376: goto B6376;
      6380: goto B6380;
      6392: goto B6392;
      6412: goto B6412;
      6414: goto B6414;
      6419: goto B6419;
      6422: goto B6422;
    else D.Trap('invalid continuation') end;
  B6253:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+21)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    if v4<>0 then begin D.ResultWord(1); begin D.Step(6265); goto B6265 end end else begin D.Step(6260); goto B6260 end;
  B6260:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := Ord(v2 = v4);
    D.ResultWord(v5);
    begin D.Step(6265); goto B6265 end;
  B6265:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6309); goto B6309 end else begin D.Step(6267); goto B6267 end;
  B6267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 6271;
    D.Enter(54,v2);
    Exit;
  B6271:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord(v2 < v5);
    if v6=0 then begin D.Step(6322); goto B6322 end else begin D.Step(6280); goto B6280 end;
  B6280:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord(v2 < v5);
    if v6=0 then begin D.Step(6322); goto B6322 end else begin D.Step(6289); goto B6289 end;
  B6289:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 6296;
    D.Enter(56,v4);
    Exit;
  B6296:
    D.ResultWord(1);
    PC := 6300;
    D.Invoke(D.Target(2),25);
    Exit;
  B6300:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 6303;
    D.Enter(57,v1);
    Exit;
  B6303:
    D.ResultWord(1);
    PC := 6307;
    D.Invoke(D.Target(2),23);
    Exit;
  B6307:
    begin D.Step(6322); goto B6322 end;
  B6309:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v5<0) or (v5>v8) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v3,v5)] := Byte(v9);
    begin D.Step(6322); goto B6322 end;
  B6322:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6326;
    D.Invoke(D.Target(2),1);
    Exit;
  B6326:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (10));
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+12)];
    v9 := Ord(v6 <= v8);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(6350); goto B6350 end end else begin D.Step(6341); goto B6341 end;
  B6341:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+14)];
    v8 := Ord(v5 <= v7);
    D.ResultWord(v8);
    begin D.Step(6350); goto B6350 end;
  B6350:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6353); goto B6353 end else begin D.Step(6352); goto B6352 end;
  B6352:
    D.ReturnFrame();
    Exit;
  B6353:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (10));
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 6365;
    D.Enter(56,v5);
    Exit;
  B6365:
    D.ResultWord(1);
    PC := 6369;
    D.Invoke(D.Target(2),25);
    Exit;
  B6369:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 6376;
    D.Enter(56,v4);
    Exit;
  B6376:
    D.ResultWord(1);
    PC := 6380;
    D.Invoke(D.Target(2),23);
    Exit;
  B6380:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+15)];
    v9 := Ord(v6 < v8);
    if v9=0 then begin D.Step(6414); goto B6414 end else begin D.Step(6392); goto B6392 end;
  B6392:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+14)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := LongInt(Int64(v8) - (1));
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) - (3));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    if (v9<0) or (v9>v12) then D.Trap('range');
    v13 := D.Bytes[D.ByteIndex(v3,v9)];
    D.ResultWord(v13);
    PC := 6412;
    D.Invoke(D.Target(2),1);
    Exit;
  B6412:
    begin D.Step(6419); goto B6419 end;
  B6414:
    D.ResultWord(32);
    PC := 6419;
    D.Invoke(D.Target(2),1);
    Exit;
  B6419:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 6422;
    D.Enter(57,v1);
    Exit;
  B6422:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B6423, B6434, B6440, B6445, B6447, B6450, B6451, B6463, B6469, B6475, B6479, B6480, B6486, B6491, B6493, B6497, B6500, B6501, B6538, B6542, B6544, B6547, B6554, B6556, B6565, B6568, B6570, B6579, B6586, B6590, B6593, B6597, B6601, B6604;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      6423: goto B6423;
      6434: goto B6434;
      6440: goto B6440;
      6445: goto B6445;
      6447: goto B6447;
      6450: goto B6450;
      6451: goto B6451;
      6463: goto B6463;
      6469: goto B6469;
      6475: goto B6475;
      6479: goto B6479;
      6480: goto B6480;
      6486: goto B6486;
      6491: goto B6491;
      6493: goto B6493;
      6497: goto B6497;
      6500: goto B6500;
      6501: goto B6501;
      6538: goto B6538;
      6542: goto B6542;
      6544: goto B6544;
      6547: goto B6547;
      6554: goto B6554;
      6556: goto B6556;
      6565: goto B6565;
      6568: goto B6568;
      6570: goto B6570;
      6579: goto B6579;
      6586: goto B6586;
      6590: goto B6590;
      6593: goto B6593;
      6597: goto B6597;
      6601: goto B6601;
      6604: goto B6604;
    else D.Trap('invalid continuation') end;
  B6423:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+16)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(6451); goto B6451 end else begin D.Step(6434); goto B6434 end;
  B6434:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6445); goto B6445 end end else begin D.Step(6440); goto B6440 end;
  B6440:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := Ord(v2 >= v4);
    D.ResultWord(v5);
    begin D.Step(6445); goto B6445 end;
  B6445:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6451); goto B6451 end else begin D.Step(6447); goto B6447 end;
  B6447:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 6450;
    D.Enter(55,v1);
    Exit;
  B6450:
    D.ReturnFrame();
    Exit;
  B6451:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (127);
    v3 := Ord(v2 < 32);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6480); goto B6480 end else begin D.Step(6463); goto B6463 end;
  B6463:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6480); goto B6480 end else begin D.Step(6469); goto B6469 end;
  B6469:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6480); goto B6480 end else begin D.Step(6475); goto B6475 end;
  B6475:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 6479;
    D.Enter(79,v2);
    Exit;
  B6479:
    D.ReturnFrame();
    Exit;
  B6480:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6491); goto B6491 end end else begin D.Step(6486); goto B6486 end;
  B6486:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := Ord(v2 = v4);
    D.ResultWord(v5);
    begin D.Step(6491); goto B6491 end;
  B6491:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6501); goto B6501 end else begin D.Step(6493); goto B6493 end;
  B6493:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 6497;
    D.Enter(67,v2);
    Exit;
  B6497:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 6500;
    D.Enter(75,v1);
    Exit;
  B6500:
    D.ReturnFrame();
    Exit;
  B6501:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v5<0) or (v5>v8) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v3,v5)];
    v10 := v9 and (127);
    v11 := Ord(v10 < 32);
    D.Words[D.Check(D.Frame^+6)] := v11;
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := LongInt(Int64(v12) - (2));
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+9)];
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := LongInt(Int64(v17) - (3));
    v19 := D.Words[D.Check(Int64(v18)+0)];
    if (v16<0) or (v16>v19) then D.Trap('range');
    v20 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v14,v16)] := Byte(v20);
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(D.Frame^+6)];
    v23 := Ord(v21 = v22);
    if v23=0 then begin D.Step(6544); goto B6544 end else begin D.Step(6538); goto B6538 end;
  B6538:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 6542;
    D.Enter(59,v2);
    Exit;
  B6542:
    begin D.Step(6601); goto B6601 end;
  B6544:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(6556); goto B6556 end else begin D.Step(6547); goto B6547 end;
  B6547:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+17);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    PC := 6554;
    D.Enter(63,v3);
    Exit;
  B6554:
    begin D.Step(6601); goto B6601 end;
  B6556:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+17);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+22)];
    if v4=0 then begin D.Step(6570); goto B6570 end else begin D.Step(6565); goto B6565 end;
  B6565:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 6568;
    D.Enter(63,v1);
    Exit;
  B6568:
    begin D.Step(6601); goto B6601 end;
  B6570:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord(v2 < v5);
    if v6=0 then begin D.Step(6597); goto B6597 end else begin D.Step(6579); goto B6579 end;
  B6579:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 6586;
    D.Enter(56,v4);
    Exit;
  B6586:
    D.ResultWord(1);
    PC := 6590;
    D.Invoke(D.Target(2),25);
    Exit;
  B6590:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 6593;
    D.Enter(57,v1);
    Exit;
  B6593:
    D.ResultWord(1);
    PC := 6597;
    D.Invoke(D.Target(2),23);
    Exit;
  B6597:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 6601;
    D.Enter(59,v2);
    Exit;
  B6601:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 6604;
    D.Enter(75,v1);
    Exit;
  B6604:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B6605, B6610, B6613, B6614, B6617, B6623, B6626, B6627, B6632, B6635;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6605: goto B6605;
      6610: goto B6610;
      6613: goto B6613;
      6614: goto B6614;
      6617: goto B6617;
      6623: goto B6623;
      6626: goto B6626;
      6627: goto B6627;
      6632: goto B6632;
      6635: goto B6635;
    else D.Trap('invalid continuation') end;
  B6605:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6614); goto B6614 end else begin D.Step(6610); goto B6610 end;
  B6610:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 6613;
    D.Enter(55,v1);
    Exit;
  B6613:
    D.ReturnFrame();
    Exit;
  B6614:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 6617;
    D.Enter(70,v1);
    Exit;
  B6617:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    if v3=0 then begin D.Step(6627); goto B6627 end else begin D.Step(6623); goto B6623 end;
  B6623:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 6626;
    D.Enter(68,v1);
    Exit;
  B6626:
    D.ReturnFrame();
    Exit;
  B6627:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(32);
    PC := 6632;
    D.Enter(80,v1);
    Exit;
  B6632:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 6635;
    D.Enter(70,v1);
    Exit;
  B6635:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B6636, B6645, B6652, B6656, B6660, B6662, B6664, B6673, B6701, B6707, B6713, B6722;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      6636: goto B6636;
      6645: goto B6645;
      6652: goto B6652;
      6656: goto B6656;
      6660: goto B6660;
      6662: goto B6662;
      6664: goto B6664;
      6673: goto B6673;
      6701: goto B6701;
      6707: goto B6707;
      6713: goto B6713;
      6722: goto B6722;
    else D.Trap('invalid continuation') end;
  B6636:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(6652); goto B6652 end else begin D.Step(6645); goto B6645 end;
  B6645:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B6652:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(6656); goto B6656 end;
  B6656:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6662); goto B6662 end end else begin D.Step(6660); goto B6660 end;
  B6660:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(6662); goto B6662 end;
  B6662:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6673); goto B6673 end else begin D.Step(6664); goto B6664 end;
  B6664:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(Int64(v3)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B6673:
    v1 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v5<0) or (v5>v8) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v4,v5)];
    v10 := v9 and (127);
    v11 := Ord(v10 < 32);
    v12 := LongInt(Int64(1) + (v11));
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := Ord(v13 >= v14);
    if v15=0 then begin D.Step(6707); goto B6707 end else begin D.Step(6701); goto B6701 end;
  B6701:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(6656); goto B6656 end;
  B6707:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(6722); goto B6722 end else begin D.Step(6713); goto B6713 end;
  B6713:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.ReturnFrame();
    Exit;
  B6722:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B6733, B6758, B6766, B6767, B6774, B6781, B6804, B6824, B6827, B6828, B6841, B6844;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      6733: goto B6733;
      6758: goto B6758;
      6766: goto B6766;
      6767: goto B6767;
      6774: goto B6774;
      6781: goto B6781;
      6804: goto B6804;
      6824: goto B6824;
      6827: goto B6827;
      6828: goto B6828;
      6841: goto B6841;
      6844: goto B6844;
    else D.Trap('invalid continuation') end;
  B6733:
    D.Reserve(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (3));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+15)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    v12 := D.Check(D.Frame^+5);
    v13 := D.Check(D.Frame^+4);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 6758;
    D.Enter(22,D.Frame^);
    Exit;
  B6758:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(6767); goto B6767 end else begin D.Step(6766); goto B6766 end;
  B6766:
    D.ReturnFrame();
    Exit;
  B6767:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(6804); goto B6804 end else begin D.Step(6774); goto B6774 end;
  B6774:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(6804); goto B6804 end else begin D.Step(6781); goto B6781 end;
  B6781:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+4);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) - (3));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if (v6<0) or (v6>v9) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v5,v6)];
    v11 := v10 and (127);
    v12 := Ord(v11 < 32);
    Dec(D.Words[D.Check(v2)],v12);
    begin D.Step(6804); goto B6804 end;
  B6804:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) + (v7));
    Inc(D.Words[D.Check(v2)],v8);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+10)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+12)];
    v15 := Ord(v12 <= v14);
    if v15=0 then begin D.Step(6828); goto B6828 end else begin D.Step(6824); goto B6824 end;
  B6824:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 6827;
    D.Enter(57,v1);
    Exit;
  B6827:
    D.ReturnFrame();
    Exit;
  B6828:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (11));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (10));
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 6841;
    D.Enter(82,v9);
    Exit;
  B6841:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 6844;
    D.Enter(62,v1);
    Exit;
  B6844:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine84;
  label B6845, B6870, B6878, B6879, B6899, B6902, B6904, B6907, B6908, B6921, B6924;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      6845: goto B6845;
      6870: goto B6870;
      6878: goto B6878;
      6879: goto B6879;
      6899: goto B6899;
      6902: goto B6902;
      6904: goto B6904;
      6907: goto B6907;
      6908: goto B6908;
      6921: goto B6921;
      6924: goto B6924;
    else D.Trap('invalid continuation') end;
  B6845:
    D.Reserve(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (3));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+15)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    v12 := D.Check(D.Frame^+5);
    v13 := D.Check(D.Frame^+4);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 6870;
    D.Enter(23,D.Frame^);
    Exit;
  B6870:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(6879); goto B6879 end else begin D.Step(6878); goto B6878 end;
  B6878:
    D.ReturnFrame();
    Exit;
  B6879:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) + (v7));
    Dec(D.Words[D.Check(v2)],v8);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+10)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+13)];
    v15 := Ord(v12 >= v14);
    if v15<>0 then begin D.ResultWord(1); begin D.Step(6902); goto B6902 end end else begin D.Step(6899); goto B6899 end;
  B6899:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(6902); goto B6902 end;
  B6902:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6908); goto B6908 end else begin D.Step(6904); goto B6904 end;
  B6904:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 6907;
    D.Enter(57,v1);
    Exit;
  B6907:
    D.ReturnFrame();
    Exit;
  B6908:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (11));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (10));
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 6921;
    D.Enter(82,v9);
    Exit;
  B6921:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 6924;
    D.Enter(62,v1);
    Exit;
  B6924:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B6925, B6935, B6936, B6952, B6989;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      6925: goto B6925;
      6935: goto B6935;
      6936: goto B6936;
      6952: goto B6952;
      6989: goto B6989;
    else D.Trap('invalid continuation') end;
  B6925:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(6936); goto B6936 end else begin D.Step(6935); goto B6935 end;
  B6935:
    D.ReturnFrame();
    Exit;
  B6936:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(6989); goto B6989 end else begin D.Step(6952); goto B6952 end;
  B6952:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) - (3));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if (v6<0) or (v6>v9) then D.Trap('range');
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) - (2));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := LongInt(Int64(v13) + (v14));
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := LongInt(Int64(v15) + (v16));
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := LongInt(Int64(v18) - (3));
    v20 := D.Words[D.Check(Int64(v19)+0)];
    if (v17<0) or (v17>v20) then D.Trap('range');
    v21 := D.Bytes[D.ByteIndex(v12,v17)];
    D.Bytes[D.ByteIndex(v3,v6)] := Byte(v21);
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := LongInt(Int64(v22) + (1));
    D.Words[D.Check(D.Frame^+7)] := v23;
    v24 := D.Words[D.Check(D.Frame^+8)];
    v25 := Ord(v23 > v24);
    if v25=0 then begin D.Step(6952); goto B6952 end else begin D.Step(6989); goto B6989 end;
  B6989:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (15));
    v3 := D.Words[D.Check(D.Frame^+5)];
    Dec(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Check(Int64(v4)+17);
    v6 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v5)],v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine86;
  label B7000, B7006, B7029, B7033, B7056, B7058, B7068, B7071;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      7000: goto B7000;
      7006: goto B7006;
      7029: goto B7029;
      7033: goto B7033;
      7056: goto B7056;
      7058: goto B7058;
      7068: goto B7068;
      7071: goto B7071;
    else D.Trap('invalid continuation') end;
  B7000:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(7033); goto B7033 end else begin D.Step(7006); goto B7006 end;
  B7006:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (3));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+15)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    v12 := D.Check(D.Frame^+5);
    v13 := D.Check(D.Frame^+6);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 7029;
    D.Enter(20,D.Frame^);
    Exit;
  B7029:
    D.Release(2);
    begin D.Step(7058); goto B7058 end;
  B7033:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (3));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+15)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    v12 := D.Check(D.Frame^+5);
    v13 := D.Check(D.Frame^+6);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 7056;
    D.Enter(22,D.Frame^);
    Exit;
  B7056:
    D.Release(2);
    begin D.Step(7058); goto B7058 end;
  B7058:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 7068;
    D.Enter(85,v8);
    Exit;
  B7068:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 7071;
    D.Enter(63,v1);
    Exit;
  B7071:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B7072, B7078, B7101, B7105, B7128, B7130, B7149, B7172, B7179, B7186, B7193, B7196, B7198, B7201, B7204, B7205, B7218, B7221;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      7072: goto B7072;
      7078: goto B7078;
      7101: goto B7101;
      7105: goto B7105;
      7128: goto B7128;
      7130: goto B7130;
      7149: goto B7149;
      7172: goto B7172;
      7179: goto B7179;
      7186: goto B7186;
      7193: goto B7193;
      7196: goto B7196;
      7198: goto B7198;
      7201: goto B7201;
      7204: goto B7204;
      7205: goto B7205;
      7218: goto B7218;
      7221: goto B7221;
    else D.Trap('invalid continuation') end;
  B7072:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(7105); goto B7105 end else begin D.Step(7078); goto B7078 end;
  B7078:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (3));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+15)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    v12 := D.Check(D.Frame^+6);
    v13 := D.Check(D.Frame^+5);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 7101;
    D.Enter(21,D.Frame^);
    Exit;
  B7101:
    D.Release(2);
    begin D.Step(7130); goto B7130 end;
  B7105:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (3));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+15)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    v12 := D.Check(D.Frame^+6);
    v13 := D.Check(D.Frame^+5);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 7128;
    D.Enter(23,D.Frame^);
    Exit;
  B7128:
    D.Release(2);
    begin D.Step(7130); goto B7130 end;
  B7130:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (10));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v9) + (v10));
    Dec(D.Words[D.Check(v8)],v11);
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := Ord(v12=0);
    if v13=0 then begin D.Step(7179); goto B7179 end else begin D.Step(7149); goto B7149 end;
  B7149:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (3));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+15)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    v12 := D.Check(D.Frame^+6);
    v13 := D.Check(D.Frame^+5);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 7172;
    D.Enter(22,D.Frame^);
    Exit;
  B7172:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(7179); goto B7179 end;
  B7179:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7186;
    D.Enter(85,v5);
    Exit;
  B7186:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := Ord(v2 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(7196); goto B7196 end end else begin D.Step(7193); goto B7193 end;
  B7193:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(7196); goto B7196 end;
  B7196:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7205); goto B7205 end else begin D.Step(7198); goto B7198 end;
  B7198:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 7201;
    D.Enter(57,v1);
    Exit;
  B7201:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 7204;
    D.Enter(63,v1);
    Exit;
  B7204:
    D.ReturnFrame();
    Exit;
  B7205:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (11));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (10));
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 7218;
    D.Enter(82,v9);
    Exit;
  B7218:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 7221;
    D.Enter(62,v1);
    Exit;
  B7221:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine88;
  label B7222, B7230, B7233, B7234, B7239, B7246, B7265, B7267, B7278, B7281, B7282, B7290, B7298, B7301, B7302, B7308, B7341, B7355, B7363, B7366, B7367, B7372;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      7222: goto B7222;
      7230: goto B7230;
      7233: goto B7233;
      7234: goto B7234;
      7239: goto B7239;
      7246: goto B7246;
      7265: goto B7265;
      7267: goto B7267;
      7278: goto B7278;
      7281: goto B7281;
      7282: goto B7282;
      7290: goto B7290;
      7298: goto B7298;
      7301: goto B7301;
      7302: goto B7302;
      7308: goto B7308;
      7341: goto B7341;
      7355: goto B7355;
      7363: goto B7363;
      7366: goto B7366;
      7367: goto B7367;
      7372: goto B7372;
    else D.Trap('invalid continuation') end;
  B7222:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+20)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(7234); goto B7234 end else begin D.Step(7230); goto B7230 end;
  B7230:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 7233;
    D.Enter(55,v1);
    Exit;
  B7233:
    D.ReturnFrame();
    Exit;
  B7234:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(7290); goto B7290 end else begin D.Step(7239); goto B7239 end;
  B7239:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(7267); goto B7267 end else begin D.Step(7246); goto B7246 end;
  B7246:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+20);
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+15)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+21)];
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 7265;
    D.Enter(9,D.Frame^);
    Exit;
  B7265:
    D.Release(1);
    begin D.Step(7267); goto B7267 end;
  B7267:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+20)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v3 >= v6);
    if v7=0 then begin D.Step(7282); goto B7282 end else begin D.Step(7278); goto B7278 end;
  B7278:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 7281;
    D.Enter(55,v1);
    Exit;
  B7281:
    D.ReturnFrame();
    Exit;
  B7282:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := LongInt(Int64(v2) + (3));
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(7308); goto B7308 end;
  B7290:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(7302); goto B7302 end else begin D.Step(7298); goto B7298 end;
  B7298:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 7301;
    D.Enter(55,v1);
    Exit;
  B7301:
    D.ReturnFrame();
    Exit;
  B7302:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := LongInt(Int64(v2) + (3));
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(7308); goto B7308 end;
  B7308:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Check(Int64(v2)+20);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+20)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v1)+1)] := v6;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+16)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) - (2));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := LongInt(Int64(v12) - (3));
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := LongInt(Int64(v15) + (15));
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Check(Int64(v17)+17);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(v14);
    D.ResultWord(v16);
    D.ResultWord(v18);
    PC := 7341;
    D.Enter(11,D.Frame^);
    Exit;
  B7341:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+10)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v3)+11)] := 0;
    v4 := D.Words[D.Check(D.Frame^)];
    PC := 7355;
    D.Enter(57,v4);
    Exit;
  B7355:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(1)<32) and Odd(Cardinal(v3) shr (1 and 31)));
    if v4=0 then begin D.Step(7367); goto B7367 end else begin D.Step(7363); goto B7363 end;
  B7363:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 7366;
    D.Enter(62,v1);
    Exit;
  B7366:
    D.ReturnFrame();
    Exit;
  B7367:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 7372;
    D.Enter(65,v1);
    Exit;
  B7372:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine89;
  label B7373, B7380, B7383, B7384, B7395, B7398, B7399, B7435, B7440;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      7373: goto B7373;
      7380: goto B7380;
      7383: goto B7383;
      7384: goto B7384;
      7395: goto B7395;
      7398: goto B7398;
      7399: goto B7399;
      7435: goto B7435;
      7440: goto B7440;
    else D.Trap('invalid continuation') end;
  B7373:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(7384); goto B7384 end else begin D.Step(7380); goto B7380 end;
  B7380:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 7383;
    D.Enter(55,v1);
    Exit;
  B7383:
    D.ReturnFrame();
    Exit;
  B7384:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+20)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v3 >= v6);
    if v7=0 then begin D.Step(7399); goto B7399 end else begin D.Step(7395); goto B7395 end;
  B7395:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 7398;
    D.Enter(55,v1);
    Exit;
  B7398:
    D.ReturnFrame();
    Exit;
  B7399:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Check(Int64(v2)+20);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+20)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v1)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    D.Words[D.Check(Int64(v1)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+16)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := LongInt(Int64(v12) - (2));
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := LongInt(Int64(v15) - (3));
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := LongInt(Int64(v18) + (15));
    v20 := D.Words[D.Check(D.Frame^)];
    v21 := D.Check(Int64(v20)+17);
    D.ResultWord(v11);
    D.ResultWord(v14);
    D.ResultWord(v17);
    D.ResultWord(v19);
    D.ResultWord(v21);
    PC := 7435;
    D.Enter(11,D.Frame^);
    Exit;
  B7435:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 7440;
    D.Enter(63,v1);
    Exit;
  B7440:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine90;
  label B7441, B7454, B7462, B7475, B7482, B7496, B7505;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      7441: goto B7441;
      7454: goto B7454;
      7462: goto B7462;
      7475: goto B7475;
      7482: goto B7482;
      7496: goto B7496;
      7505: goto B7505;
    else D.Trap('invalid continuation') end;
  B7441:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 7454;
    D.Invoke(D.Target(2),8);
    Exit;
  B7454:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) - (5));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(7505); goto B7505 end else begin D.Step(7462); goto B7462 end;
  B7462:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if (v4<0) or (v4>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v3,v4)];
    if v8=0 then begin D.Step(7505); goto B7505 end else begin D.Step(7475); goto B7475 end;
  B7475:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(7505); goto B7505 end else begin D.Step(7482); goto B7482 end;
  B7482:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if (v4<0) or (v4>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v3,v4)];
    D.ResultWord(v8);
    PC := 7496;
    D.Invoke(D.Target(2),1);
    Exit;
  B7496:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) + (8));
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(7454); goto B7454 end;
  B7505:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine91;
  label B7506, B7514, B7536, B7543;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      7506: goto B7506;
      7514: goto B7514;
      7536: goto B7536;
      7543: goto B7543;
    else D.Trap('invalid continuation') end;
  B7506:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+25)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(7536); goto B7536 end else begin D.Step(7514); goto B7514 end;
  B7514:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+23)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+26)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+24)];
    if (v5<0) or (v5>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Words[D.Check(Int64(v1)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Check(Int64(v9)+26);
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Check(Int64(v11)+25);
    Dec(D.Words[D.Check(v12)],1);
    D.ReturnFrame();
    Exit;
  B7536:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 7543;
    D.IndirectCall();
    Exit;
  B7543:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine93;
  label B7544;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      7544: goto B7544;
    else D.Trap('invalid continuation') end;
  B7544:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+19)];
    v4 := v3 and (31);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    v7 := D.Words[D.Check(Int64(v6)+18)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(v8)];
    v10 := D.Words[D.Check(Int64(v9)+19)];
    v11 := SarLongInt(v10,5 and 31);
    if (v11<0) or (v11>7) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v7)+(v11))];
    v13 := Ord((Cardinal(v4)<32) and Odd(Cardinal(v12) shr (v4 and 31)));
    D.ResultWord(v13);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine92;
  label B7566, B7572, B7580, B7582, B7584, B7585, B7594, B7596, B7598, B7600, B7605, B7607, B7608, B7611;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7566: goto B7566;
      7572: goto B7572;
      7580: goto B7580;
      7582: goto B7582;
      7584: goto B7584;
      7585: goto B7585;
      7594: goto B7594;
      7596: goto B7596;
      7598: goto B7598;
      7600: goto B7600;
      7605: goto B7605;
      7607: goto B7607;
      7608: goto B7608;
      7611: goto B7611;
    else D.Trap('invalid continuation') end;
  B7566:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+19);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 7572;
    D.Enter(91,v3);
    Exit;
  B7572:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Global(3)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(7585); goto B7585 end else begin D.Step(7580); goto B7580 end;
  B7580:
    PC := 7582;
    D.Enter(93,D.Frame^);
    Exit;
  B7582:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7585); goto B7585 end else begin D.Step(7584); goto B7584 end;
  B7584:
    D.ReturnFrame();
    Exit;
  B7585:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Check(Int64(v4)+19);
    D.ResultWord(v5);
    PC := 7594;
    D.IndirectCall();
    Exit;
  B7594:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7566); goto B7566 end else begin D.Step(7596); goto B7596 end;
  B7596:
    PC := 7598;
    D.Enter(93,D.Frame^);
    Exit;
  B7598:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7605); goto B7605 end end else begin D.Step(7600); goto B7600 end;
  B7600:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := Ord(v2 = 10);
    D.ResultWord(v3);
    begin D.Step(7605); goto B7605 end;
  B7605:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7608); goto B7608 end else begin D.Step(7607); goto B7607 end;
  B7607:
    D.ReturnFrame();
    Exit;
  B7608:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 7611;
    D.Enter(55,v1);
    Exit;
  B7611:
    begin D.Step(7566); goto B7566 end;
  end;
  procedure Routine94;
  label B7613, B7640, B7659, B7661, B7675;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      7613: goto B7613;
      7640: goto B7640;
      7659: goto B7659;
      7661: goto B7661;
      7675: goto B7675;
    else D.Trap('invalid continuation') end;
  B7613:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+19)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (2));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+15)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) - (3));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    if (v9<0) or (v9>v12) then D.Trap('range');
    D.Bytes[D.ByteIndex(v7,v9)] := Byte(0);
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+20)];
    v15 := Ord(v14 <> 2147483520);
    if v15=0 then begin D.Step(7661); goto B7661 end else begin D.Step(7640); goto B7640 end;
  B7640:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+20);
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+15)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+21)];
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 7659;
    D.Enter(9,D.Frame^);
    Exit;
  B7659:
    D.Release(1);
    begin D.Step(7661); goto B7661 end;
  B7661:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 7675;
    D.Invoke(D.Target(3),6);
    Exit;
  B7675:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := LongInt(Int64(v4) + (1));
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B7692, B7720, B7728, B7731, B7743, B7746, B7754, B7762, B7769, B7772, B7778, B7782, B7797, B7804, B7814, B7819, B7824, B7830, B7835, B7840, B7846, B7848, B7865, B7881, B7883, B7888, B7894, B7903, B7918, B7921, B7926, B7940, B7942, B7944, B7945, B7955, B7959, B7965, B7968, B7972, B7978, B7981, B7989, B7994, B8002, B8007, B8015, B8020, B8028, B8034, B8041, B8060, B8067, B8074, B8076, B8078, B8082, B8084, B8092, B8096, B8100, B8107, B8124, B8126, B8127, B8134, B8136, B8153, B8155, B8156, B8167, B8171, B8175, B8182, B8184, B8191, B8194, B8196, B8202, B8205, B8207, B8209, B8211, B8215, B8222, B8224, B8231, B8234, B8236, B8242, B8245, B8247, B8254, B8256, B8258, B8265;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7692: goto B7692;
      7720: goto B7720;
      7728: goto B7728;
      7731: goto B7731;
      7743: goto B7743;
      7746: goto B7746;
      7754: goto B7754;
      7762: goto B7762;
      7769: goto B7769;
      7772: goto B7772;
      7778: goto B7778;
      7782: goto B7782;
      7797: goto B7797;
      7804: goto B7804;
      7814: goto B7814;
      7819: goto B7819;
      7824: goto B7824;
      7830: goto B7830;
      7835: goto B7835;
      7840: goto B7840;
      7846: goto B7846;
      7848: goto B7848;
      7865: goto B7865;
      7881: goto B7881;
      7883: goto B7883;
      7888: goto B7888;
      7894: goto B7894;
      7903: goto B7903;
      7918: goto B7918;
      7921: goto B7921;
      7926: goto B7926;
      7940: goto B7940;
      7942: goto B7942;
      7944: goto B7944;
      7945: goto B7945;
      7955: goto B7955;
      7959: goto B7959;
      7965: goto B7965;
      7968: goto B7968;
      7972: goto B7972;
      7978: goto B7978;
      7981: goto B7981;
      7989: goto B7989;
      7994: goto B7994;
      8002: goto B8002;
      8007: goto B8007;
      8015: goto B8015;
      8020: goto B8020;
      8028: goto B8028;
      8034: goto B8034;
      8041: goto B8041;
      8060: goto B8060;
      8067: goto B8067;
      8074: goto B8074;
      8076: goto B8076;
      8078: goto B8078;
      8082: goto B8082;
      8084: goto B8084;
      8092: goto B8092;
      8096: goto B8096;
      8100: goto B8100;
      8107: goto B8107;
      8124: goto B8124;
      8126: goto B8126;
      8127: goto B8127;
      8134: goto B8134;
      8136: goto B8136;
      8153: goto B8153;
      8155: goto B8155;
      8156: goto B8156;
      8167: goto B8167;
      8171: goto B8171;
      8175: goto B8175;
      8182: goto B8182;
      8184: goto B8184;
      8191: goto B8191;
      8194: goto B8194;
      8196: goto B8196;
      8202: goto B8202;
      8205: goto B8205;
      8207: goto B8207;
      8209: goto B8209;
      8211: goto B8211;
      8215: goto B8215;
      8222: goto B8222;
      8224: goto B8224;
      8231: goto B8231;
      8234: goto B8234;
      8236: goto B8236;
      8242: goto B8242;
      8245: goto B8245;
      8247: goto B8247;
      8254: goto B8254;
      8256: goto B8256;
      8258: goto B8258;
      8265: goto B8265;
    else D.Trap('invalid continuation') end;
  B7692:
    D.SaveValues();
    D.Reserve(20);
    v1 := D.Pool()+154;
    D.Words[D.Check(D.Frame^+28)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+18)] := v2;
    D.Words[D.Check(D.Frame^+20)] := 2147483520;
    D.Words[D.Check(D.Frame^+21)] := 2147483520;
    D.Words[D.Check(D.Frame^+23)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+24)] := v3;
    PC := 7720;
    D.Invoke(D.Target(2),41);
    Exit;
  B7720:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+21)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(7731); goto B7731 end else begin D.Step(7728); goto B7728 end;
  B7728:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+21)] := v1;
    begin D.Step(7731); goto B7731 end;
  B7731:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 1162629924);
    if v4=0 then begin D.Step(7746); goto B7746 end else begin D.Step(7743); goto B7743 end;
  B7743:
    D.Trap('TRAP 79');
    Exit;
  B7746:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(7769); goto B7769 end else begin D.Step(7754); goto B7754 end;
  B7754:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(7769); goto B7769 end else begin D.Step(7762); goto B7762 end;
  B7762:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+20)] := v2;
    begin D.Step(7772); goto B7772 end;
  B7769:
    D.Words[D.Check(D.Frame^+20)] := 2147483520;
    begin D.Step(7772); goto B7772 end;
  B7772:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7782); goto B7782 end else begin D.Step(7778); goto B7778 end;
  B7778:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    begin D.Step(7782); goto B7782 end;
  B7782:
    v1 := D.Check(D.Frame^+23);
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (4));
    D.ForwardWords(v1,v4,2);
    D.Words[D.Check(D.Frame^+25)] := 0;
    D.Words[D.Check(D.Frame^+26)] := 0;
    begin D.Step(7797); goto B7797 end;
  B7797:
    v1 := D.Words[D.Check(D.Frame^+25)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(7819); goto B7819 end else begin D.Step(7804); goto B7804 end;
  B7804:
    v1 := D.Words[D.Check(D.Frame^+23)];
    v2 := D.Words[D.Check(D.Frame^+25)];
    v3 := D.Words[D.Check(D.Frame^+24)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(7819); goto B7819 end else begin D.Step(7814); goto B7814 end;
  B7814:
    v1 := D.Check(D.Frame^+25);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(7797); goto B7797 end;
  B7819:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7824;
    D.Enter(14,D.Frame^);
    Exit;
  B7824:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7846); goto B7846 end end else begin D.Step(7830); goto B7830 end;
  B7830:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7846); goto B7846 end end else begin D.Step(7835); goto B7835 end;
  B7835:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7846); goto B7846 end end else begin D.Step(7840); goto B7840 end;
  B7840:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(2),5);
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(7846); goto B7846 end;
  B7846:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7881); goto B7881 end else begin D.Step(7848); goto B7848 end;
  B7848:
    v1 := D.Words[D.Check(D.Frame^+21)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 7865;
    D.Invoke(D.Target(3),6);
    Exit;
  B7865:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B7881:
    PC := 7883;
    D.Enter(90,D.Frame^);
    Exit;
  B7883:
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+17)] := 0;
    begin D.Step(7888); goto B7888 end;
  B7888:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(7926); goto B7926 end else begin D.Step(7894); goto B7894 end;
  B7894:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^-3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(7926); goto B7926 end else begin D.Step(7903); goto B7903 end;
  B7903:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^-3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := v4 and (127);
    v6 := Ord(v5 < 32);
    if v6=0 then begin D.Step(7921); goto B7921 end else begin D.Step(7918); goto B7918 end;
  B7918:
    v1 := D.Check(D.Frame^+17);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(7921); goto B7921 end;
  B7921:
    v1 := D.Check(D.Frame^+15);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(7888); goto B7888 end;
  B7926:
    v1 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(7945); goto B7945 end else begin D.Step(7940); goto B7940 end;
  B7940:
    PC := 7942;
    D.Enter(92,D.Frame^);
    Exit;
  B7942:
    PC := 7944;
    D.Enter(94,D.Frame^);
    Exit;
  B7944:
    D.ReturnFrame();
    Exit;
  B7945:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <= 16);
    D.Words[D.Check(D.Frame^+22)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7981); goto B7981 end else begin D.Step(7955); goto B7955 end;
  B7955:
    D.ResultWord(1);
    PC := 7959;
    D.Invoke(D.Target(2),23);
    Exit;
  B7959:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7968); goto B7968 end else begin D.Step(7965); goto B7965 end;
  B7965:
    D.Words[D.Check(D.Frame^+22)] := 1;
    begin D.Step(7968); goto B7968 end;
  B7968:
    D.ResultWord(1);
    PC := 7972;
    D.Invoke(D.Target(2),25);
    Exit;
  B7972:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7981); goto B7981 end else begin D.Step(7978); goto B7978 end;
  B7978:
    D.Words[D.Check(D.Frame^+22)] := 1;
    begin D.Step(7981); goto B7981 end;
  B7981:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    PC := 7989;
    D.Enter(57,D.Frame^);
    Exit;
  B7989:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 >= 14);
    if v2=0 then begin D.Step(8002); goto B8002 end else begin D.Step(7994); goto B7994 end;
  B7994:
    D.Words[D.Check(D.Frame^+13)] := 3;
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) - (4));
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(8034); goto B8034 end;
  B8002:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 >= 11);
    if v2=0 then begin D.Step(8015); goto B8015 end else begin D.Step(8007); goto B8007 end;
  B8007:
    D.Words[D.Check(D.Frame^+13)] := 2;
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) - (3));
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(8034); goto B8034 end;
  B8015:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 >= 8);
    if v2=0 then begin D.Step(8028); goto B8028 end else begin D.Step(8020); goto B8020 end;
  B8020:
    D.Words[D.Check(D.Frame^+13)] := 1;
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) - (2));
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(8034); goto B8034 end;
  B8028:
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(8034); goto B8034 end;
  B8034:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(8060); goto B8060 end else begin D.Step(8041); goto B8041 end;
  B8041:
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+17)] := 0;
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Pool()+153;
    v3 := D.Words[D.Check(D.Frame^-3)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    begin D.Step(8060); goto B8060 end;
  B8060:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(8084); goto B8084 end else begin D.Step(8067); goto B8067 end;
  B8067:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    if v3=0 then begin D.Step(8078); goto B8078 end else begin D.Step(8074); goto B8074 end;
  B8074:
    PC := 8076;
    D.Enter(62,D.Frame^);
    Exit;
  B8076:
    begin D.Step(8096); goto B8096 end;
  B8078:
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 8082;
    D.Enter(65,D.Frame^);
    Exit;
  B8082:
    begin D.Step(8096); goto B8096 end;
  B8084:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8096); goto B8096 end else begin D.Step(8092); goto B8092 end;
  B8092:
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 8096;
    D.Enter(65,D.Frame^);
    Exit;
  B8096:
    v1 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    PC := 8100;
    D.Enter(91,D.Frame^);
    Exit;
  B8100:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(8127); goto B8127 end else begin D.Step(8107); goto B8107 end;
  B8107:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := v1 and (31);
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(D.Frame^+19)];
    v5 := SarLongInt(v4,5 and 31);
    if (v5<0) or (v5>7) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v6) shr (v2 and 31)));
    if v7=0 then begin D.Step(8127); goto B8127 end else begin D.Step(8124); goto B8124 end;
  B8124:
    PC := 8126;
    D.Enter(94,D.Frame^);
    Exit;
  B8126:
    D.ReturnFrame();
    Exit;
  B8127:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Store(v2);
    v3 := D.Check(D.Frame^+19);
    D.ResultWord(v3);
    PC := 8134;
    D.IndirectCall();
    Exit;
  B8134:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8096); goto B8096 end else begin D.Step(8136); goto B8136 end;
  B8136:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := v1 and (31);
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(D.Frame^+19)];
    v5 := SarLongInt(v4,5 and 31);
    if (v5<0) or (v5>7) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v6) shr (v2 and 31)));
    if v7=0 then begin D.Step(8156); goto B8156 end else begin D.Step(8153); goto B8153 end;
  B8153:
    PC := 8155;
    D.Enter(94,D.Frame^);
    Exit;
  B8155:
    D.ReturnFrame();
    Exit;
  B8156:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := Ord((v2>=0) and (v2<=147));
    D.ResultWord(v2);
    if v3=0 then begin PC := 8481; Exit end else begin D.Step(8167); goto B8167 end;
  B8167:
    v1 := D.Words[D.Check(D.Frame^+28)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8171:
    v1 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    PC := 8175;
    D.Enter(91,D.Frame^);
    Exit;
  B8175:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Store(v2);
    v3 := D.Check(D.Frame^+19);
    D.ResultWord(v3);
    PC := 8182;
    D.IndirectCall();
    Exit;
  B8182:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8096); goto B8096 end else begin D.Step(8184); goto B8184 end;
  B8184:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1 = 136);
    if v2=0 then begin D.Step(8196); goto B8196 end else begin D.Step(8191); goto B8191 end;
  B8191:
    D.ResultWord(1);
    PC := 8194;
    D.Enter(86,D.Frame^);
    Exit;
  B8194:
    begin D.Step(8096); goto B8096 end;
  B8196:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(8207); goto B8207 end else begin D.Step(8202); goto B8202 end;
  B8202:
    D.ResultWord(1);
    PC := 8205;
    D.Enter(87,D.Frame^);
    Exit;
  B8205:
    begin D.Step(8096); goto B8096 end;
  B8207:
    PC := 8209;
    D.Enter(55,D.Frame^);
    Exit;
  B8209:
    begin D.Step(8096); goto B8096 end;
  B8211:
    v1 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    PC := 8215;
    D.Enter(91,D.Frame^);
    Exit;
  B8215:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Store(v2);
    v3 := D.Check(D.Frame^+19);
    D.ResultWord(v3);
    PC := 8222;
    D.IndirectCall();
    Exit;
  B8222:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8096); goto B8096 end else begin D.Step(8224); goto B8224 end;
  B8224:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1 = 136);
    if v2=0 then begin D.Step(8236); goto B8236 end else begin D.Step(8231); goto B8231 end;
  B8231:
    D.ResultWord(0);
    PC := 8234;
    D.Enter(86,D.Frame^);
    Exit;
  B8234:
    begin D.Step(8096); goto B8096 end;
  B8236:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(8247); goto B8247 end else begin D.Step(8242); goto B8242 end;
  B8242:
    D.ResultWord(0);
    PC := 8245;
    D.Enter(87,D.Frame^);
    Exit;
  B8245:
    begin D.Step(8096); goto B8096 end;
  B8247:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1 = 131);
    if v2=0 then begin D.Step(8258); goto B8258 end else begin D.Step(8254); goto B8254 end;
  B8254:
    PC := 8256;
    D.Enter(84,D.Frame^);
    Exit;
  B8256:
    begin D.Step(8096); goto B8096 end;
  B8258:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1 = 130);
    if v2=0 then begin PC := 8269; Exit end else begin D.Step(8265); goto B8265 end;
  B8265:
    PC := 8267;
    D.Enter(83,D.Frame^);
    Exit;
  end;
  procedure Routine2_1;
  label B8267, B8269, B8271, B8273, B8286, B8288, B8290, B8292, B8300, B8316, B8345, B8347, B8349, B8352, B8355, B8358, B8361, B8363, B8366, B8368, B8371, B8373, B8376, B8378, B8381, B8383, B8386, B8390, B8393, B8395, B8398, B8400, B8403, B8407, B8410, B8413, B8416, B8420, B8423, B8432, B8436, B8438, B8439, B8448, B8453, B8455, B8459, B8462, B8464, B8467, B8474, B8478, B8481, B8482, B8486;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      8267: goto B8267;
      8269: goto B8269;
      8271: goto B8271;
      8273: goto B8273;
      8286: goto B8286;
      8288: goto B8288;
      8290: goto B8290;
      8292: goto B8292;
      8300: goto B8300;
      8316: goto B8316;
      8345: goto B8345;
      8347: goto B8347;
      8349: goto B8349;
      8352: goto B8352;
      8355: goto B8355;
      8358: goto B8358;
      8361: goto B8361;
      8363: goto B8363;
      8366: goto B8366;
      8368: goto B8368;
      8371: goto B8371;
      8373: goto B8373;
      8376: goto B8376;
      8378: goto B8378;
      8381: goto B8381;
      8383: goto B8383;
      8386: goto B8386;
      8390: goto B8390;
      8393: goto B8393;
      8395: goto B8395;
      8398: goto B8398;
      8400: goto B8400;
      8403: goto B8403;
      8407: goto B8407;
      8410: goto B8410;
      8413: goto B8413;
      8416: goto B8416;
      8420: goto B8420;
      8423: goto B8423;
      8432: goto B8432;
      8436: goto B8436;
      8438: goto B8438;
      8439: goto B8439;
      8448: goto B8448;
      8453: goto B8453;
      8455: goto B8455;
      8459: goto B8459;
      8462: goto B8462;
      8464: goto B8464;
      8467: goto B8467;
      8474: goto B8474;
      8478: goto B8478;
      8481: goto B8481;
      8482: goto B8482;
      8486: goto B8486;
    else D.Trap('invalid continuation') end;
  B8267:
    begin PC := 8096; Exit end;
  B8269:
    PC := 8271;
    D.Enter(55,D.Frame^);
    Exit;
  B8271:
    begin PC := 8096; Exit end;
  B8273:
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+17)] := 0;
    PC := 8286;
    D.Enter(63,D.Frame^);
    Exit;
  B8286:
    begin PC := 8096; Exit end;
  B8288:
    PC := 8290;
    D.Enter(89,D.Frame^);
    Exit;
  B8290:
    begin PC := 8096; Exit end;
  B8292:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(8345); goto B8345 end else begin D.Step(8300); goto B8300 end;
  B8300:
    D.Words[D.Check(D.Frame^+17)] := 0;
    D.Words[D.Check(D.Frame^+27)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+29)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(8345); goto B8345 end else begin D.Step(8316); goto B8316 end;
  B8316:
    v1 := D.Check(D.Frame^+17);
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+27)];
    v4 := D.Words[D.Check(D.Frame^-3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    v6 := v5 and (127);
    v7 := Ord(v6 < 32);
    Inc(D.Words[D.Check(v1)],v7);
    v8 := D.Words[D.Check(D.Frame^+27)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+27)] := v9;
    v10 := D.Words[D.Check(D.Frame^+29)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(8316); goto B8316 end else begin D.Step(8345); goto B8345 end;
  B8345:
    PC := 8347;
    D.Enter(63,D.Frame^);
    Exit;
  B8347:
    begin PC := 8096; Exit end;
  B8349:
    D.ResultWord(0);
    PC := 8352;
    D.Enter(76,D.Frame^);
    Exit;
  B8352:
    begin PC := 8096; Exit end;
  B8355:
    D.ResultWord(1);
    PC := 8358;
    D.Enter(76,D.Frame^);
    Exit;
  B8358:
    begin PC := 8096; Exit end;
  B8361:
    PC := 8363;
    D.Enter(77,D.Frame^);
    Exit;
  B8363:
    begin PC := 8096; Exit end;
  B8366:
    PC := 8368;
    D.Enter(78,D.Frame^);
    Exit;
  B8368:
    begin PC := 8096; Exit end;
  B8371:
    PC := 8373;
    D.Enter(70,D.Frame^);
    Exit;
  B8373:
    begin PC := 8096; Exit end;
  B8376:
    PC := 8378;
    D.Enter(75,D.Frame^);
    Exit;
  B8378:
    begin PC := 8096; Exit end;
  B8381:
    PC := 8383;
    D.Enter(81,D.Frame^);
    Exit;
  B8383:
    begin PC := 8096; Exit end;
  B8386:
    D.ResultWord(32);
    PC := 8390;
    D.Enter(67,D.Frame^);
    Exit;
  B8390:
    begin PC := 8096; Exit end;
  B8393:
    PC := 8395;
    D.Enter(68,D.Frame^);
    Exit;
  B8395:
    begin PC := 8096; Exit end;
  B8398:
    PC := 8400;
    D.Enter(64,D.Frame^);
    Exit;
  B8400:
    begin PC := 8096; Exit end;
  B8403:
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 8407;
    D.Enter(65,D.Frame^);
    Exit;
  B8407:
    begin PC := 8096; Exit end;
  B8410:
    D.ResultWord(1);
    PC := 8413;
    D.Enter(88,D.Frame^);
    Exit;
  B8413:
    begin PC := 8096; Exit end;
  B8416:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 8420;
    D.Enter(88,D.Frame^);
    Exit;
  B8420:
    begin PC := 8096; Exit end;
  B8423:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2=0);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin PC := 8096; Exit end;
  B8432:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    PC := 8436;
    D.Enter(63,D.Frame^);
    Exit;
  B8436:
    PC := 8438;
    D.Enter(94,D.Frame^);
    Exit;
  B8438:
    D.ReturnFrame();
    Exit;
  B8439:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    D.Words[D.Check(Int64(v1)+4)] := v3;
    begin PC := 8096; Exit end;
  B8448:
    v1 := D.Check(D.Frame^+19);
    v2 := D.Words[D.Check(D.Frame^+21)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8453;
    D.Enter(12,D.Frame^);
    Exit;
  B8453:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8462); goto B8462 end else begin D.Step(8455); goto B8455 end;
  B8455:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 8459;
    D.Enter(80,D.Frame^);
    Exit;
  B8459:
    begin PC := 8096; Exit end;
  B8462:
    PC := 8464;
    D.Enter(55,D.Frame^);
    Exit;
  B8464:
    begin PC := 8096; Exit end;
  B8467:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Store(v2);
    v3 := D.Check(D.Frame^+19);
    D.ResultWord(v3);
    PC := 8474;
    D.IndirectCall();
    Exit;
  B8474:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 8478;
    D.Enter(80,D.Frame^);
    Exit;
  B8478:
    begin PC := 8096; Exit end;
  B8481:
    v1 := D.Argument();
    begin D.Step(8482); goto B8482 end;
  B8482:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 8486;
    D.Enter(80,D.Frame^);
    Exit;
  B8486:
    begin PC := 8096; Exit end;
  end;
  procedure Routine5;
  label B8489, B8497, B8499, B8505, B8514, B8516, B8520, B8522, B8527, B8534, B8539, B8551, B8569, B8576, B8580, B8591, B8612;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      8489: goto B8489;
      8497: goto B8497;
      8499: goto B8499;
      8505: goto B8505;
      8514: goto B8514;
      8516: goto B8516;
      8520: goto B8520;
      8522: goto B8522;
      8527: goto B8527;
      8534: goto B8534;
      8539: goto B8539;
      8551: goto B8551;
      8569: goto B8569;
      8576: goto B8576;
      8580: goto B8580;
      8591: goto B8591;
      8612: goto B8612;
    else D.Trap('invalid continuation') end;
  B8489:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(8499); goto B8499 end else begin D.Step(8497); goto B8497 end;
  B8497:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(8499); goto B8499 end;
  B8499:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8514); goto B8514 end end else begin D.Step(8505); goto B8505 end;
  B8505:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 1162629924);
    D.ResultWord(v4);
    begin D.Step(8514); goto B8514 end;
  B8514:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8520); goto B8520 end else begin D.Step(8516); goto B8516 end;
  B8516:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B8520:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(8522); goto B8522 end;
  B8522:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(8539); goto B8539 end else begin D.Step(8527); goto B8527 end;
  B8527:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(8539); goto B8539 end else begin D.Step(8534); goto B8534 end;
  B8534:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(8522); goto B8522 end;
  B8539:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 8551;
    D.Invoke(D.Target(3),6);
    Exit;
  B8551:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 8569;
    D.Invoke(D.Target(3),6);
    Exit;
  B8569:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(8580); goto B8580 end else begin D.Step(8576); goto B8576 end;
  B8576:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B8580:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(8612); goto B8612 end else begin D.Step(8591); goto B8591 end;
  B8591:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v7,v8)];
    D.Bytes[D.ByteIndex(v6,v4)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(8591); goto B8591 end else begin D.Step(8612); goto B8612 end;
  B8612:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    D.Bytes[D.ByteIndex(v6,v4)] := Byte(0);
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+0)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine95;
  label B8624, B8785, B8792, B8802, B8817, B8826;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      8624: goto B8624;
      8785: goto B8785;
      8792: goto B8792;
      8802: goto B8802;
      8817: goto B8817;
      8826: goto B8826;
    else D.Trap('invalid continuation') end;
  B8624:
    D.Reserve(2);
    v1 := D.Words[D.Global(2)];
    v2 := D.Reserve(7);
    D.Bytes[D.ByteIndex(v2,0)] := Byte(13);
    D.Bytes[D.ByteIndex(v2,1)] := Byte(10);
    D.Bytes[D.ByteIndex(v2,2)] := Byte(30);
    D.Bytes[D.ByteIndex(v2,3)] := Byte(144);
    D.Bytes[D.ByteIndex(v2,4)] := Byte(145);
    D.Bytes[D.ByteIndex(v2,5)] := Byte(147);
    D.Bytes[D.ByteIndex(v2,6)] := Byte(150);
    D.Bytes[D.ByteIndex(v2,7)] := Byte(151);
    D.Bytes[D.ByteIndex(v2,8)] := Byte(9);
    D.Bytes[D.ByteIndex(v2,9)] := Byte(138);
    D.Bytes[D.ByteIndex(v2,10)] := Byte(23);
    D.Bytes[D.ByteIndex(v2,11)] := Byte(4);
    D.Bytes[D.ByteIndex(v2,12)] := Byte(131);
    D.Bytes[D.ByteIndex(v2,13)] := Byte(130);
    D.Bytes[D.ByteIndex(v2,14)] := Byte(8);
    D.Bytes[D.ByteIndex(v2,15)] := Byte(137);
    D.Bytes[D.ByteIndex(v2,16)] := Byte(136);
    D.Bytes[D.ByteIndex(v2,17)] := Byte(134);
    D.Bytes[D.ByteIndex(v2,18)] := Byte(135);
    D.Bytes[D.ByteIndex(v2,19)] := Byte(128);
    D.Bytes[D.ByteIndex(v2,20)] := Byte(129);
    D.Bytes[D.ByteIndex(v2,21)] := Byte(26);
    D.Bytes[D.ByteIndex(v2,22)] := Byte(7);
    D.Bytes[D.ByteIndex(v2,23)] := Byte(18);
    D.Bytes[D.ByteIndex(v2,24)] := Byte(20);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    PC := 8785;
    D.Enter(6,D.Frame^);
    Exit;
  B8785:
    D.Release(7);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 255;
    begin D.Step(8792); goto B8792 end;
  B8792:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (127);
    v3 := Ord(v2 < 32);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8817); goto B8817 end else begin D.Step(8802); goto B8802 end;
  B8802:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := SarLongInt(v2,5 and 31);
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 and (31);
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := D.Check(v4);
    if Cardinal(v6)>31 then D.Trap('set element');
    D.Words[v7] := D.Words[v7] or (1 shl v6);
    begin D.Step(8817); goto B8817 end;
  B8817:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8792); goto B8792 end else begin D.Step(8826); goto B8826 end;
  B8826:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine96;
  label B8827, B8840, B8843, B8848, B8851;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8827: goto B8827;
      8840: goto B8840;
      8843: goto B8843;
      8848: goto B8848;
      8851: goto B8851;
    else D.Trap('invalid continuation') end;
  B8827:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 1;
    D.Words[D.Check(D.Frame^+5)] := 2;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(8843); goto B8843 end else begin D.Step(8840); goto B8840 end;
  B8840:
    D.Trap('TRAP 72');
    Exit;
  B8843:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(8851); goto B8851 end else begin D.Step(8848); goto B8848 end;
  B8848:
    D.Trap('TRAP 72');
    Exit;
  B8851:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B8852, B8856, B8858;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      8852: goto B8852;
      8856: goto B8856;
      8858: goto B8858;
    else D.Trap('invalid continuation') end;
  B8852:
    D.Words[D.Global(4)] := 2147483520;
    PC := 8856;
    D.Enter(96,D.Frame^);
    Exit;
  B8856:
    PC := 8858;
    D.Enter(95,D.Frame^);
    Exit;
  B8858:
    v1 := D.Token(0,7);
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v2)+0)] := 1162629924;
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v3)+3)] := 0;
    v4 := D.Words[D.Global(6)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v8 := D.Words[D.Global(6)];
    v9 := LongInt(Int64(v8) + (4));
    v10 := LongInt(Int64(v9) + (1));
    v11 := -(1);
    D.Words[D.Check(Int64(v10)+0)] := v11;
    D.Words[D.Check(Int64(v9)+0)] := 2147483520;
    v12 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v12)+3)] := 1;
    v13 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v13)+4)] := 1;
    v14 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v14)+5)] := 5;
    v15 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v15)+1)] := 0;
    v16 := D.Words[D.Global(5)];
    v17 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v16)+2)] := v17;
    v18 := D.Words[D.Global(5)];
    v19 := D.Token(1,1);
    D.Words[D.Check(Int64(v18)+6)] := v19;
    v20 := D.Words[D.Global(5)];
    v21 := D.Token(1,7);
    D.Words[D.Check(Int64(v20)+7)] := v21;
    v22 := D.Words[D.Global(5)];
    v23 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v22)+0)] := v23;
    v24 := D.Words[D.Global(5)];
    D.Words[D.Global(4)] := v24;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    388..451: Routine6;
    452..452: Routine7;
    468..662: Routine3;
    663..761: Routine4;
    765..796: Routine8;
    798..895: Routine10;
    913..1086: Routine9;
    1087..1239: Routine11;
    1240..1270: Routine13;
    1281..1304: Routine12;
    1306..1315: Routine14;
    1351..1394: Routine15;
    1397..1451: Routine16;
    1460..1496: Routine17;
    1497..1517: Routine18;
    1518..1540: Routine19;
    1541..1662: Routine20;
    1666..1777: Routine21;
    1796..1861: Routine22;
    1865..1934: Routine23;
    1938..1948: Routine24;
    1949..1969: Routine25;
    1972..1985: Routine26;
    1986..2018: Routine27;
    2022..2053: Routine28;
    2058..2092: Routine29;
    2093..2121: Routine30;
    2122..2170: Routine31;
    2171..2216: Routine32;
    2217..2269: Routine34;
    2270..2321: Routine35;
    2322..2379: Routine36;
    2380..2423: Routine33;
    2424..2497: Routine37;
    2498..2642: Routine38;
    2643..2673: Routine39;
    2674..2715: Routine40;
    2716..2816: Routine41;
    2817..2969: Routine42;
    2970..3036: Routine43;
    3040..3075: Routine44;
    3079..3159: Routine45;
    3160..3220: Routine46;
    3221..3228: Routine47;
    3229..3276: Routine48;
    3277..3411: Routine49;
    3412..3474: Routine50;
    3475..3528: Routine51;
    3545..3582: Routine52;
    3583..4144: Routine1;
    4147..4273: Routine1_1;
    4276..4290: Routine53;
    4291..4316: Routine54;
    4319..4332: Routine55;
    4333..4345: Routine56;
    4346..4358: Routine57;
    4359..4404: Routine58;
    4405..4452: Routine59;
    4453..4494: Routine60;
    4495..4617: Routine61;
    4618..4624: Routine62;
    4625..4632: Routine63;
    4633..4652: Routine64;
    4653..4746: Routine66;
    4747..4896: Routine65;
    4901..5080: Routine67;
    5081..5228: Routine68;
    5229..5443: Routine69;
    5444..5514: Routine70;
    5515..5561: Routine71;
    5576..5661: Routine72;
    5662..5753: Routine73;
    5754..5846: Routine74;
    5847..5975: Routine75;
    5976..6018: Routine76;
    6019..6135: Routine77;
    6136..6252: Routine78;
    6253..6422: Routine79;
    6423..6604: Routine80;
    6605..6635: Routine81;
    6636..6722: Routine82;
    6733..6844: Routine83;
    6845..6924: Routine84;
    6925..6989: Routine85;
    7000..7071: Routine86;
    7072..7221: Routine87;
    7222..7372: Routine88;
    7373..7440: Routine89;
    7441..7505: Routine90;
    7506..7543: Routine91;
    7544..7544: Routine93;
    7566..7611: Routine92;
    7613..7675: Routine94;
    7692..8265: Routine2;
    8267..8486: Routine2_1;
    8489..8612: Routine5;
    8624..8826: Routine95;
    8827..8851: Routine96;
    8852..8858: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
