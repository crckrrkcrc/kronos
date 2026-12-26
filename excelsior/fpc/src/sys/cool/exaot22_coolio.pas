unit ExAot22_coolIO;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cool/coolIO.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init22(var Image: TCodeModule);
procedure Run22(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init22(var Image: TCodeModule);
  const DataBytes: array[0..255] of Byte = (
    99,111,111,108,73,79,0,0,34,37,115,34,58,32,37,37,115,0,0,0,37,115,0,0,0,0,0,0,114,0,0,0,
    114,0,0,0,0,0,0,0,37,115,46,100,0,0,0,0,37,115,46,109,0,0,0,0,37,115,46,115,121,109,0,0,
    37,115,46,115,121,109,0,0,104,119,0,0,37,115,46,114,101,102,0,0,104,119,0,0,37,115,46,99,111,100,0,0,
    104,119,0,0,37,115,46,99,111,100,0,0,119,0,0,0,240,2,0,0,18,3,0,0,18,3,0,0,52,3,0,0,
    58,3,0,0,92,3,0,0,130,3,0,0,168,3,0,0,206,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    87,65,82,78,73,78,71,58,32,34,37,115,34,32,37,37,115,0,0,0,37,115,0,0,114,119,0,0,0,0,0,0,
    46,6,0,0,184,2,0,0,249,3,0,0,138,5,0,0,170,4,0,0,64,0,0,0,134,0,0,0,194,0,0,0,
    73,1,0,0,200,1,0,0,205,1,0,0,55,2,0,0,97,2,0,0,218,4,0,0,16,5,0,0,94,5,0,0);

  begin with Image do begin
    Name := 'coolIO'; Path := Name+'.pas';
    Pool := 48; Procs := 16; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 13; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 64;
    Imports[2].Target := 38;
    Imports[3].Target := 36;
    Imports[4].Target := 34;
    Imports[5].Target := 32;
    Imports[6].Target := 52;
  end end;

procedure Run22(var PC: Integer; const D: TDirectContext);
  procedure Routine5;
  label B64, B85, B113, B114, B115, B119, B131, B133;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      64: goto B64;
      85: goto B85;
      113: goto B113;
      114: goto B114;
      115: goto B115;
      119: goto B119;
      131: goto B131;
      133: goto B133;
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
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.ExternalWord(D.Target(4),8);
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(133); goto B133 end else begin D.Step(85); goto B85 end;
  B85:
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
    PC := 113;
    D.Invoke(D.Target(5),6);
    Exit;
  B113:
    D.ResultWord(3);
    begin D.Step(114); goto B114 end;
  B114:
    v1 := D.Argument();
    D.Release(v1);
    begin D.Step(115); goto B115 end;
  B115:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Pool()+5;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 131;
    D.IndirectCall();
    Exit;
  B131:
    D.Release(1);
    begin D.Step(133); goto B133 end;
  B133:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B134, B146, B148, B155, B159, B178;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      134: goto B134;
      146: goto B146;
      148: goto B148;
      155: goto B155;
      159: goto B159;
      178: goto B178;
    else D.Trap('invalid continuation') end;
  B134:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(148); goto B148 end else begin D.Step(146); goto B146 end;
  B146:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B148:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 4096);
    if v2=0 then begin D.Step(159); goto B159 end else begin D.Step(155); goto B155 end;
  B155:
    D.Words[D.Check(D.Frame^+5)] := 4096;
    begin D.Step(159); goto B159 end;
  B159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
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
    PC := 178;
    D.Invoke(D.Target(4),34);
    Exit;
  B178:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (5));
    v5 := D.Words[D.Check(D.Frame^+5)];
    Dec(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+3)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B194, B205, B214, B216, B218, B223, B229, B250, B256, B275, B289, B291, B296, B309, B312;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      194: goto B194;
      205: goto B205;
      214: goto B214;
      216: goto B216;
      218: goto B218;
      223: goto B223;
      229: goto B229;
      250: goto B250;
      256: goto B256;
      275: goto B275;
      289: goto B289;
      291: goto B291;
      296: goto B296;
      309: goto B309;
      312: goto B312;
    else D.Trap('invalid continuation') end;
  B194:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(205); goto B205 end;
  B205:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(229); goto B229 end else begin D.Step(214); goto B214 end;
  B214:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 216;
    D.Enter(6,D.Frame^);
    Exit;
  B216:
    v1 := D.Argument();
    if v1=0 then begin D.Step(223); goto B223 end else begin D.Step(218); goto B218 end;
  B218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B223:
    v1 := D.Pool()+6;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 229;
    D.Enter(5,D.Frame^);
    Exit;
  B229:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := LongInt(Int64(v6) + (3));
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := Ord(v8 = 30);
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(291); goto B291 end else begin D.Step(250); goto B250 end;
  B250:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 10);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(291); goto B291 end else begin D.Step(256); goto B256 end;
  B256:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v4);
    v5 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := LongInt(Int64(v8) - (1));
    v10 := Ord(v6 >= v9);
    if v10=0 then begin D.Step(205); goto B205 end else begin D.Step(275); goto B275 end;
  B275:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(Int64(v4)+16);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 289;
    D.Invoke(D.Target(7),3);
    Exit;
  B289:
    begin D.Step(205); goto B205 end;
  B291:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(312); goto B312 end else begin D.Step(296); goto B296 end;
  B296:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Bytes[D.ByteIndex(v6,v4)];
    v8 := Ord(v7 = 13);
    if v8=0 then begin D.Step(312); goto B312 end else begin D.Step(309); goto B309 end;
  B309:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(312); goto B312 end;
  B312:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.Bytes[D.ByteIndex(v5,v3)] := Byte(0);
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v8)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B329, B357, B363, B368, B374, B391, B402, B408, B412, B428, B455;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      329: goto B329;
      357: goto B357;
      363: goto B363;
      368: goto B368;
      374: goto B374;
      391: goto B391;
      402: goto B402;
      408: goto B408;
      412: goto B412;
      428: goto B428;
      455: goto B455;
    else D.Trap('invalid continuation') end;
  B329:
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
    if v4=$7FFFFF80 then D.Trap('NIL');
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
    PC := 357;
    D.Invoke(D.Target(4),63);
    Exit;
  B357:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 363;
    D.Enter(5,D.Frame^);
    Exit;
  B363:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(455); goto B455 end else begin D.Step(368); goto B368 end;
  B368:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 374;
    D.Invoke(D.Target(7),1);
    Exit;
  B374:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.ResultWord(v7);
    PC := 391;
    D.Invoke(D.Target(4),18);
    Exit;
  B391:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 > 4096);
    if v6=0 then begin D.Step(408); goto B408 end else begin D.Step(402); goto B402 end;
  B402:
    D.Words[D.Check(D.Frame^+9)] := 4096;
    begin D.Step(412); goto B412 end;
  B408:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(412); goto B412 end;
  B412:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 428;
    D.Invoke(D.Target(7),3);
    Exit;
  B428:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+3)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(256);
    D.ResultWord(1);
    PC := 455;
    D.Invoke(D.Target(7),3);
    Exit;
  B455:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B456, B460;
  var v1: LongInt;
  begin
    case PC of
      456: goto B456;
      460: goto B460;
    else D.Trap('invalid continuation') end;
  B456:
    v1 := D.Argument();
    D.Store(v1);
    D.Trap('TRAP 72');
    Exit;
  B460:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B461, B487, B493, B498, B514, B519, B540, B552, B557, B562, B566;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      461: goto B461;
      487: goto B487;
      493: goto B493;
      498: goto B498;
      514: goto B514;
      519: goto B519;
      540: goto B540;
      552: goto B552;
      557: goto B557;
      562: goto B562;
      566: goto B566;
    else D.Trap('invalid continuation') end;
  B461:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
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
    PC := 487;
    D.Invoke(D.Target(4),63);
    Exit;
  B487:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 493;
    D.Enter(5,D.Frame^);
    Exit;
  B493:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(552); goto B552 end else begin D.Step(498); goto B498 end;
  B498:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    PC := 514;
    D.Invoke(D.Target(4),18);
    Exit;
  B514:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(1);
    PC := 519;
    D.Invoke(D.Target(7),3);
    Exit;
  B519:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v2)+5)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := SarLongInt(v5,2 and 31);
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 540;
    D.Invoke(D.Target(4),34);
    Exit;
  B540:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 552;
    D.Enter(5,D.Frame^);
    Exit;
  B552:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 557;
    D.Invoke(D.Target(4),3);
    Exit;
  B557:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(566); goto B566 end else begin D.Step(562); goto B562 end;
  B562:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 566;
    D.Enter(5,D.Frame^);
    Exit;
  B566:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B567, B578, B579, B602, B608;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      567: goto B567;
      578: goto B578;
      579: goto B579;
      602: goto B602;
      608: goto B608;
    else D.Trap('invalid continuation') end;
  B567:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(579); goto B579 end else begin D.Step(578); goto B578 end;
  B578:
    D.ReturnFrame();
    Exit;
  B579:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v3)+5)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 602;
    D.Invoke(D.Target(4),35);
    Exit;
  B602:
    v1 := D.Pool()+9;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 608;
    D.Enter(5,D.Frame^);
    Exit;
  B608:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B609, B624, B629, B638, B641, B647, B652, B663, B667, B685, B687, B691;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      609: goto B609;
      624: goto B624;
      629: goto B629;
      638: goto B638;
      641: goto B641;
      647: goto B647;
      652: goto B652;
      663: goto B663;
      667: goto B667;
      685: goto B685;
      687: goto B687;
      691: goto B691;
    else D.Trap('invalid continuation') end;
  B609:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Token(0,11);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(624); goto B624 end;
  B624:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(647); goto B647 end else begin D.Step(629); goto B629 end;
  B629:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 638;
    D.Invoke(D.Target(6),3);
    Exit;
  B638:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(647); goto B647 end else begin D.Step(641); goto B641 end;
  B641:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(624); goto B624 end;
  B647:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(667); goto B667 end else begin D.Step(652); goto B652 end;
  B652:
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
    PC := 663;
    D.Invoke(D.Target(4),2);
    Exit;
  B663:
    D.Release(1);
    begin D.Step(687); goto B687 end;
  B667:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+10)];
    if v2=$7FFFFF80 then D.Trap('NIL');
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
    PC := 685;
    D.Invoke(D.Target(4),47);
    Exit;
  B685:
    D.Release(2);
    begin D.Step(687); goto B687 end;
  B687:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 691;
    D.Enter(5,D.Frame^);
    Exit;
  B691:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B696, B712, B749, B752, B777, B785, B786, B811, B819, B820, B825, B826, B851, B859, B860, B885, B897, B898, B923, B935, B936, B961, B973, B974, B999, B1011, B1012, B1016;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      696: goto B696;
      712: goto B712;
      749: goto B749;
      752: goto B752;
      777: goto B777;
      785: goto B785;
      786: goto B786;
      811: goto B811;
      819: goto B819;
      820: goto B820;
      825: goto B825;
      826: goto B826;
      851: goto B851;
      859: goto B859;
      860: goto B860;
      885: goto B885;
      897: goto B897;
      898: goto B898;
      923: goto B923;
      935: goto B935;
      936: goto B936;
      961: goto B961;
      973: goto B973;
      974: goto B974;
      999: goto B999;
      1011: goto B1011;
      1012: goto B1012;
      1016: goto B1016;
    else D.Trap('invalid continuation') end;
  B696:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Pool()+28;
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 712;
    D.Invoke(D.Target(7),1);
    Exit;
  B712:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v7)+7)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+3)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := Ord((v14>=0) and (v14<=8));
    D.ResultWord(v14);
    if v15=0 then begin D.Step(1012); goto B1012 end else begin D.Step(749); goto B749 end;
  B749:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B752:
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
    PC := 777;
    D.Invoke(D.Target(3),4);
    Exit;
  B777:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v3);
    PC := 785;
    D.Enter(8,D.Frame^);
    Exit;
  B785:
    D.ReturnFrame();
    Exit;
  B786:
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
    PC := 811;
    D.Invoke(D.Target(3),4);
    Exit;
  B811:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v3);
    PC := 819;
    D.Enter(8,D.Frame^);
    Exit;
  B819:
    D.ReturnFrame();
    Exit;
  B820:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 825;
    D.Enter(8,D.Frame^);
    Exit;
  B825:
    D.ReturnFrame();
    Exit;
  B826:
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
    PC := 851;
    D.Invoke(D.Target(3),4);
    Exit;
  B851:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v3);
    PC := 859;
    D.Enter(10,D.Frame^);
    Exit;
  B859:
    D.ReturnFrame();
    Exit;
  B860:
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
    PC := 885;
    D.Invoke(D.Target(3),4);
    Exit;
  B885:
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
    PC := 897;
    D.Enter(12,D.Frame^);
    Exit;
  B897:
    D.ReturnFrame();
    Exit;
  B898:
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
    PC := 923;
    D.Invoke(D.Target(3),4);
    Exit;
  B923:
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
    PC := 935;
    D.Enter(12,D.Frame^);
    Exit;
  B935:
    D.ReturnFrame();
    Exit;
  B936:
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
    PC := 961;
    D.Invoke(D.Target(3),4);
    Exit;
  B961:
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
    PC := 973;
    D.Enter(12,D.Frame^);
    Exit;
  B973:
    D.ReturnFrame();
    Exit;
  B974:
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
    PC := 999;
    D.Invoke(D.Target(3),4);
    Exit;
  B999:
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
    PC := 1011;
    D.Enter(12,D.Frame^);
    Exit;
  B1011:
    D.ReturnFrame();
    Exit;
  B1012:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B1016:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1017, B1032, B1042, B1047, B1054, B1066, B1072, B1085, B1087, B1097, B1105, B1116, B1126, B1133, B1140, B1146, B1151, B1153, B1158, B1165, B1167, B1175, B1188, B1193;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1017: goto B1017;
      1032: goto B1032;
      1042: goto B1042;
      1047: goto B1047;
      1054: goto B1054;
      1066: goto B1066;
      1072: goto B1072;
      1085: goto B1085;
      1087: goto B1087;
      1097: goto B1097;
      1105: goto B1105;
      1116: goto B1116;
      1126: goto B1126;
      1133: goto B1133;
      1140: goto B1140;
      1146: goto B1146;
      1151: goto B1151;
      1153: goto B1153;
      1158: goto B1158;
      1165: goto B1165;
      1167: goto B1167;
      1175: goto B1175;
      1188: goto B1188;
      1193: goto B1193;
    else D.Trap('invalid continuation') end;
  B1017:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(7) shr (v4 and 31)));
    if v5=0 then begin D.Step(1087); goto B1087 end else begin D.Step(1032); goto B1032 end;
  B1032:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1188); goto B1188 end else begin D.Step(1042); goto B1042 end;
  B1042:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    PC := 1047;
    D.Invoke(D.Target(4),3);
    Exit;
  B1047:
    v1 := D.Pool()+37;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1054;
    D.Enter(5,D.Frame^);
    Exit;
  B1054:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1066;
    D.Invoke(D.Target(7),3);
    Exit;
  B1066:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 1072;
    D.Invoke(D.Target(7),2);
    Exit;
  B1072:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1085;
    D.Invoke(D.Target(7),3);
    Exit;
  B1085:
    begin D.Step(1188); goto B1188 end;
  B1087:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(480) shr (v3 and 31)));
    if v4=0 then begin D.Step(1167); goto B1167 end else begin D.Step(1097); goto B1097 end;
  B1097:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1188); goto B1188 end else begin D.Step(1105); goto B1105 end;
  B1105:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    if v6=0 then begin D.Step(1140); goto B1140 end else begin D.Step(1116); goto B1116 end;
  B1116:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(384) shr (v3 and 31)));
    if v4=0 then begin D.Step(1140); goto B1140 end else begin D.Step(1126); goto B1126 end;
  B1126:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(4),6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1133;
    D.Invoke(D.Target(4),44);
    Exit;
  B1133:
    v1 := D.Pool()+38;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1140;
    D.Enter(5,D.Frame^);
    Exit;
  B1140:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    if v3=0 then begin D.Step(1153); goto B1153 end else begin D.Step(1146); goto B1146 end;
  B1146:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1151;
    D.Invoke(D.Target(4),3);
    Exit;
  B1151:
    begin D.Step(1158); goto B1158 end;
  B1153:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1158;
    D.Invoke(D.Target(4),4);
    Exit;
  B1158:
    v1 := D.Pool()+39;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1165;
    D.Enter(5,D.Frame^);
    Exit;
  B1165:
    begin D.Step(1188); goto B1188 end;
  B1167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(1188); goto B1188 end else begin D.Step(1175); goto B1175 end;
  B1175:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1188;
    D.Invoke(D.Target(7),3);
    Exit;
  B1188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 1193;
    D.Invoke(D.Target(7),2);
    Exit;
  B1193:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1194, B1205, B1210, B1215, B1226, B1233, B1239, B1241;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1194: goto B1194;
      1205: goto B1205;
      1210: goto B1210;
      1215: goto B1215;
      1226: goto B1226;
      1233: goto B1233;
      1239: goto B1239;
      1241: goto B1241;
    else D.Trap('invalid continuation') end;
  B1194:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(2)];
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1210); goto B1210 end else begin D.Step(1205); goto B1205 end;
  B1205:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 1210;
    D.Invoke(D.Target(4),61);
    Exit;
  B1210:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1241); goto B1241 end else begin D.Step(1215); goto B1215 end;
  B1215:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Global(4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v3);
    PC := 1226;
    D.Invoke(D.Target(6),7);
    Exit;
  B1226:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1233;
    D.Invoke(D.Target(4),3);
    Exit;
  B1233:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1239;
    D.Invoke(D.Target(7),2);
    Exit;
  B1239:
    begin D.Step(1210); goto B1210 end;
  B1241:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1242, B1278, B1293;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1242: goto B1242;
      1278: goto B1278;
      1293: goto B1293;
    else D.Trap('invalid continuation') end;
  B1242:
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
    PC := 1278;
    D.Invoke(D.Target(5),6);
    Exit;
  B1278:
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
    PC := 1293;
    D.IndirectCall();
    Exit;
  B1293:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1296, B1312, B1318, B1326, B1327, B1338, B1344, B1352, B1353, B1359;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1296: goto B1296;
      1312: goto B1312;
      1318: goto B1318;
      1326: goto B1326;
      1327: goto B1327;
      1338: goto B1338;
      1344: goto B1344;
      1352: goto B1352;
      1353: goto B1353;
      1359: goto B1359;
    else D.Trap('invalid continuation') end;
  B1296:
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
    PC := 1312;
    D.Invoke(D.Target(6),1);
    Exit;
  B1312:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1327); goto B1327 end else begin D.Step(1318); goto B1318 end;
  B1318:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1326;
    D.Enter(13,v4);
    Exit;
  B1326:
    D.ReturnFrame();
    Exit;
  B1327:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+46;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 1338;
    D.Invoke(D.Target(4),1);
    Exit;
  B1338:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1353); goto B1353 end else begin D.Step(1344); goto B1344 end;
  B1344:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1352;
    D.Enter(13,v4);
    Exit;
  B1352:
    D.ReturnFrame();
    Exit;
  B1353:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1359;
    D.Invoke(D.Target(7),1);
    Exit;
  B1359:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Global(4)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1374, B1384, B1390, B1392, B1394, B1400, B1406, B1414, B1416;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1374: goto B1374;
      1384: goto B1384;
      1390: goto B1390;
      1392: goto B1392;
      1394: goto B1394;
      1400: goto B1400;
      1406: goto B1406;
      1414: goto B1414;
      1416: goto B1416;
    else D.Trap('invalid continuation') end;
  B1374:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1390); goto B1390 end end else begin D.Step(1384); goto B1384 end;
  B1384:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(1390); goto B1390 end;
  B1390:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1394); goto B1394 end else begin D.Step(1392); goto B1392 end;
  B1392:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1394:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1400;
    D.Invoke(D.Target(4),60);
    Exit;
  B1400:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1416); goto B1416 end else begin D.Step(1406); goto B1406 end;
  B1406:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1414;
    D.Enter(13,v4);
    Exit;
  B1414:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1416:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1418, B1430, B1435, B1438, B1442, B1449, B1452, B1456, B1458, B1467, B1478, B1483, B1491, B1493, B1494, B1511, B1526, B1543, B1553, B1554, B1561, B1566, B1574, B1576, B1577;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1418: goto B1418;
      1430: goto B1430;
      1435: goto B1435;
      1438: goto B1438;
      1442: goto B1442;
      1449: goto B1449;
      1452: goto B1452;
      1456: goto B1456;
      1458: goto B1458;
      1467: goto B1467;
      1478: goto B1478;
      1483: goto B1483;
      1491: goto B1491;
      1493: goto B1493;
      1494: goto B1494;
      1511: goto B1511;
      1526: goto B1526;
      1543: goto B1543;
      1553: goto B1553;
      1554: goto B1554;
      1561: goto B1561;
      1566: goto B1566;
      1574: goto B1574;
      1576: goto B1576;
      1577: goto B1577;
    else D.Trap('invalid continuation') end;
  B1418:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+12)] := v2;
    PC := 1430;
    D.Enter(4,D.Frame^);
    Exit;
  B1430:
    v1 := D.Global(2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1435;
    D.Enter(15,D.Frame^);
    Exit;
  B1435:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1442); goto B1442 end else begin D.Step(1438); goto B1438 end;
  B1438:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Global(2)] := v1;
    begin D.Step(1442); goto B1442 end;
  B1442:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1449;
    D.Enter(15,D.Frame^);
    Exit;
  B1449:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1456); goto B1456 end else begin D.Step(1452); goto B1452 end;
  B1452:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Global(3)] := v1;
    begin D.Step(1456); goto B1456 end;
  B1456:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1458); goto B1458 end;
  B1458:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 1467;
    D.Invoke(D.Target(3),12);
    Exit;
  B1467:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(61);
    PC := 1478;
    D.Invoke(D.Target(3),13);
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
    v5 := Ord(v4 <> 61);
    D.ResultWord(v5);
    begin D.Step(1491); goto B1491 end;
  B1491:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1494); goto B1494 end else begin D.Step(1493); goto B1493 end;
  B1493:
    D.ReturnFrame();
    Exit;
  B1494:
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
    PC := 1511;
    D.Invoke(D.Target(3),9);
    Exit;
  B1511:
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
    PC := 1526;
    D.Invoke(D.Target(3),13);
    Exit;
  B1526:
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
    PC := 1543;
    D.Invoke(D.Target(3),9);
    Exit;
  B1543:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Pool()+47;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1554); goto B1554 end else begin D.Step(1553); goto B1553 end;
  B1553:
    D.ReturnFrame();
    Exit;
  B1554:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 1561;
    D.Enter(14,D.Frame^);
    Exit;
  B1561:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1574); goto B1574 end end else begin D.Step(1566); goto B1566 end;
  B1566:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 32);
    D.ResultWord(v5);
    begin D.Step(1574); goto B1574 end;
  B1574:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1577); goto B1577 end else begin D.Step(1576); goto B1576 end;
  B1576:
    D.ReturnFrame();
    Exit;
  B1577:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1458); goto B1458 end;
  end;
  procedure Routine0;
  label B1582;
  var v1, v2: LongInt;
  begin
    case PC of
      1582: goto B1582;
    else D.Trap('invalid continuation') end;
  B1582:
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
    64..133: Routine5;
    134..178: Routine6;
    194..312: Routine7;
    329..455: Routine8;
    456..460: Routine9;
    461..566: Routine10;
    567..608: Routine11;
    609..691: Routine12;
    696..1016: Routine1;
    1017..1193: Routine2;
    1194..1241: Routine4;
    1242..1293: Routine13;
    1296..1359: Routine14;
    1374..1416: Routine15;
    1418..1577: Routine3;
    1582..1582: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
