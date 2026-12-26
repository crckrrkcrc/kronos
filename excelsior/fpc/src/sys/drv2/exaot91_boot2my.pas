unit ExAot91_boot2MY;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv2/boot2MY.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init91(var Image: TCodeModule);
procedure Run91(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init91(var Image: TCodeModule);
  const DataBytes: array[0..27] of Byte = (
    98,111,111,116,50,77,89,0,148,1,0,0,20,0,0,0,121,0,0,0,174,0,0,0,41,1,0,0);

  begin with Image do begin
    Name := 'boot2MY'; Path := Name+'.pas';
    Pool := 2; Procs := 5; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 8; SetLength(Imports,0);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
  end end;

procedure Run91(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B20, B28, B61, B70, B75, B87, B94, B103, B120;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      20: goto B20;
      28: goto B28;
      61: goto B61;
      70: goto B70;
      75: goto B75;
      87: goto B87;
      94: goto B94;
      103: goto B103;
      120: goto B120;
    else D.Trap('invalid continuation') end;
  B20:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(28); goto B28 end;
  B28:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := KronosDivide(v2,5,kdDiv);
    v4 := v3 and (1);
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    v6 := D.Words[D.Global(2)];
    v7 := LongInt(RolDWord(Cardinal(v6),18 and 31));
    v8 := v5 or (v7);
    D.Words[D.Check(Int64(v1)+0)] := v8;
    v9 := D.Words[D.Global(4)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := KronosDivide(v10,5,kdMod);
    v12 := LongInt(Int64(v11) + (1));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := KronosDivide(v13,10,kdDiv);
    v15 := LongInt(RolDWord(Cardinal(v14),8 and 31));
    v16 := v12 or (v15);
    v17 := v16 or (134217728);
    D.Words[D.Check(Int64(v9)+0)] := v17;
    begin D.Step(61); goto B61 end;
  B61:
    v1 := D.Ports[Word(31280)];
    v2 := 32 and (v1);
    if v2=0 then begin D.Step(61); goto B61 end else begin D.Step(70); goto B70 end;
  B70:
    D.Ports[Word(31280)] := 1;
    begin D.Step(75); goto B75 end;
  B75:
    v1 := D.Ports[Word(31280)];
    v2 := 160 and (v1);
    v3 := Ord(v2 = 128);
    if v3=0 then begin D.Step(75); goto B75 end else begin D.Step(87); goto B87 end;
  B87:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    D.Ports[Word(31281)] := v2;
    begin D.Step(94); goto B94 end;
  B94:
    v1 := D.Ports[Word(31280)];
    v2 := 32 and (v1);
    if v2=0 then begin D.Step(94); goto B94 end else begin D.Step(103); goto B103 end;
  B103:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    D.ForwardWords(v1,v2,1024);
    v3 := D.Ports[Word(31280)];
    v4 := 32768 and (v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(28); goto B28 end else begin D.Step(120); goto B120 end;
  B120:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B121, B132, B135, B140, B147, B153, B159, B168, B170;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      121: goto B121;
      132: goto B132;
      135: goto B135;
      140: goto B140;
      147: goto B147;
      153: goto B153;
      159: goto B159;
      168: goto B168;
      170: goto B170;
    else D.Trap('invalid continuation') end;
  B121:
    D.Reserve(5);
    v1 := D.Words[D.Check(Int64(0)+0)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 2048;
    begin D.Step(132); goto B132 end;
  B132:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    begin D.Step(135); goto B135 end;
  B135:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 2147483520);
    if v2=0 then begin D.Step(159); goto B159 end else begin D.Step(140); goto B140 end;
  B140:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(159); goto B159 end else begin D.Step(147); goto B147 end;
  B147:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(159); goto B159 end else begin D.Step(153); goto B153 end;
  B153:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(135); goto B135 end;
  B159:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(170); goto B170 end else begin D.Step(168); goto B168 end;
  B168:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B170:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(132); goto B132 end;
  end;
  procedure Routine3;
  label B174, B199, B232, B233, B240, B246, B250, B265, B270, B273, B296;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      174: goto B174;
      199: goto B199;
      232: goto B232;
      233: goto B233;
      240: goto B240;
      246: goto B246;
      250: goto B250;
      265: goto B265;
      270: goto B270;
      273: goto B273;
      296: goto B296;
    else D.Trap('invalid continuation') end;
  B174:
    D.Reserve(9);
    D.Words[D.Check(D.Frame^+8)] := 14336;
    D.Words[D.Check(D.Frame^+9)] := 15360;
    D.Words[D.Global(3)] := 12288;
    v1 := LongInt(Int64(12288) + (1));
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(2)] := 8192;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 199;
    D.Enter(1,D.Frame^);
    Exit;
  B199:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+16);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := LongInt(Int64(v2) + (10));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := LongInt(Int64(v4) + (4095));
    v6 := SarLongInt(v5,12 and 31);
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (9));
    D.Words[D.Check(D.Frame^+11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v9) + (8));
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := Ord(v12 <= 0);
    if v13=0 then begin D.Step(233); goto B233 end else begin D.Step(232); goto B232 end;
  B232:
    D.Finished^ := True;
    Exit;
  B233:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := 4 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(246); goto B246 end else begin D.Step(240); goto B240 end;
  B240:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ForwardWords(v1,v2,v3);
    begin D.Step(250); goto B250 end;
  B246:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 250;
    D.Enter(1,D.Frame^);
    Exit;
  B250:
    D.Words[D.Check(D.Frame^+5)] := 16384;
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) - (256));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Global(6)] := 0;
    begin D.Step(265); goto B265 end;
  B265:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(296); goto B296 end else begin D.Step(270); goto B270 end;
  B270:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 273;
    D.Enter(1,D.Frame^);
    Exit;
  B273:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1024);
    v2 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Global(6);
    Inc(D.Words[D.Check(v5)],1024);
    v6 := D.Check(D.Frame^+12);
    Dec(D.Words[D.Check(v6)],1);
    begin D.Step(265); goto B265 end;
  B296:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B297, B403;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39: LongInt;
  begin
    case PC of
      297: goto B297;
      403: goto B403;
    else D.Trap('invalid continuation') end;
  B297:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 16520;
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(16520)+0)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) - (256));
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (8));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (10));
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+3)] := 0;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+2)] := 0;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v11)+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Check(Int64(v14)+20);
    D.Words[D.Check(Int64(v13)+4)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v16)+6)] := 0;
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := LongInt(Int64(v19) + (9));
    D.Words[D.Check(Int64(v18)+0)] := v20;
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(Int64(v21)+4)];
    D.Words[D.Check(D.Frame^+4)] := v22;
    v23 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v23)],1);
    v24 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v24)+0)] := 5;
    v25 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v25)],1);
    v26 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v26)+0)] := 0;
    v27 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v27)],1);
    v28 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v28)+0)] := 1;
    v29 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v29)],1);
    v30 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v30)+0)] := 0;
    v31 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v31)],1);
    v32 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v32)+0)] := 16384;
    v33 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v33)],1);
    v34 := D.Words[D.Check(D.Frame^+4)];
    v35 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v34)+0)] := v35;
    v36 := D.Words[D.Check(D.Frame^+5)];
    v37 := D.Words[D.Check(Int64(v36)+0)];
    v38 := D.Words[D.Check(Int64(v37)+0)];
    D.Words[D.Check(D.Frame^+4)] := v38;
    D.Words[D.Check(Int64(v38)+0)] := 8488384;
    v39 := D.Check(D.Frame^+5);
    D.ResultWord(v39);
    D.ResultWord(v39);
    PC := 403;
    D.TransferProcess();
    Exit;
  B403:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B404, B405, B407, B408;
  var v1: LongInt;
  begin
    case PC of
      404: goto B404;
      405: goto B405;
      407: goto B407;
      408: goto B408;
    else D.Trap('invalid continuation') end;
  B404:
    PC := 405;
    D.Enter(2,D.Frame^);
    Exit;
  B405:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    PC := 407;
    D.Enter(3,D.Frame^);
    Exit;
  B407:
    PC := 408;
    D.Enter(4,D.Frame^);
    Exit;
  B408:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    20..120: Routine1;
    121..170: Routine2;
    174..296: Routine3;
    297..403: Routine4;
    404..408: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
