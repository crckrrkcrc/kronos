unit ExAot402_ModelMisc;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/ModelMisc.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init402(var Image: TCodeModule);
procedure Run402(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init402(var Image: TCodeModule);
  const DataBytes: array[0..83] of Byte = (
    77,111,100,101,108,77,105,115,99,0,0,0,68,97,110,103,101,33,32,67,114,97,115,104,32,105,110,32,109,111,100,101,
    108,58,32,37,115,0,0,0,179,3,0,0,228,1,0,0,15,2,0,0,35,2,0,0,251,2,0,0,150,3,0,0,
    151,2,0,0,22,3,0,0,87,0,0,0,87,1,0,0,44,0,0,0);

  begin with Image do begin
    Name := 'ModelMisc'; Path := Name+'.pas';
    Pool := 10; Procs := 11; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 23; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 34;
    Imports[1].Target := 55;
    Imports[2].Target := 0;
    Imports[3].Target := 403;
    Imports[4].Target := 408;
    Imports[5].Target := 399;
  end end;

procedure Run402(var PC: Integer; const D: TDirectContext);
  procedure Routine10;
  label B44, B80, B86;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      44: goto B44;
      80: goto B80;
      86: goto B86;
    else D.Trap('invalid continuation') end;
  B44:
    D.Reserve(3);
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
    v7 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Reserve(2);
    v9 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v8)+1)] := v9;
    D.Words[D.Check(Int64(v8)+0)] := 80;
    v10 := D.Pool()+3;
    D.ResultWord(v10);
    D.ResultWord(25);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.RestoreValues(v11);
    D.ResultWord(0);
    PC := 80;
    D.Invoke(D.Target(6),4);
    Exit;
  B80:
    D.Release(3);
    D.ResultWord(6);
    PC := 86;
    D.Invoke(D.Target(3),4);
    Exit;
  B86:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B87, B121, B134, B147, B160, B173, B186, B197, B226, B228, B233, B235, B240, B242, B247, B249, B256, B260, B267, B271, B278, B282, B289, B293, B296, B302, B305, B311;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      87: goto B87;
      121: goto B121;
      134: goto B134;
      147: goto B147;
      160: goto B160;
      173: goto B173;
      186: goto B186;
      197: goto B197;
      226: goto B226;
      228: goto B228;
      233: goto B233;
      235: goto B235;
      240: goto B240;
      242: goto B242;
      247: goto B247;
      249: goto B249;
      256: goto B256;
      260: goto B260;
      267: goto B267;
      271: goto B271;
      278: goto B278;
      282: goto B282;
      289: goto B289;
      293: goto B293;
      296: goto B296;
      302: goto B302;
      305: goto B305;
      311: goto B311;
    else D.Trap('invalid continuation') end;
  B87:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Global(2);
    Inc(D.Words[D.Check(v2)],32768);
    v3 := D.Global(3);
    Inc(D.Words[D.Check(v3)],32768);
    v4 := D.Global(4);
    Inc(D.Words[D.Check(v4)],32768);
    v5 := D.Global(5);
    Inc(D.Words[D.Check(v5)],32768);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Global(3)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(160); goto B160 end else begin D.Step(121); goto B121 end;
  B121:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Global(4)];
    v8 := D.Words[D.Global(5)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(147); goto B147 end else begin D.Step(134); goto B134 end;
  B134:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+2)] := 2;
    begin D.Step(197); goto B197 end;
  B147:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+2)] := 0;
    begin D.Step(197); goto B197 end;
  B160:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Global(4)];
    v8 := D.Words[D.Global(5)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(186); goto B186 end else begin D.Step(173); goto B173 end;
  B173:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+2)] := 0;
    begin D.Step(197); goto B197 end;
  B186:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+2)] := 2;
    begin D.Step(197); goto B197 end;
  B197:
    v1 := D.Global(2);
    Dec(D.Words[D.Check(v1)],32768);
    v2 := D.Global(3);
    Dec(D.Words[D.Check(v2)],32768);
    v3 := D.Global(4);
    Dec(D.Words[D.Check(v3)],32768);
    v4 := D.Global(5);
    Dec(D.Words[D.Check(v4)],32768);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 < 0);
    if v6=0 then begin D.Step(228); goto B228 end else begin D.Step(226); goto B226 end;
  B226:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(228); goto B228 end;
  B228:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(235); goto B235 end else begin D.Step(233); goto B233 end;
  B233:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(235); goto B235 end;
  B235:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(242); goto B242 end else begin D.Step(240); goto B240 end;
  B240:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(242); goto B242 end;
  B242:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(249); goto B249 end else begin D.Step(247); goto B247 end;
  B247:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(249); goto B249 end;
  B249:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(260); goto B260 end else begin D.Step(256); goto B256 end;
  B256:
    D.Words[D.Check(D.Frame^+5)] := 65535;
    begin D.Step(260); goto B260 end;
  B260:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(271); goto B271 end else begin D.Step(267); goto B267 end;
  B267:
    D.Words[D.Check(D.Frame^+6)] := 65535;
    begin D.Step(271); goto B271 end;
  B271:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(282); goto B282 end else begin D.Step(278); goto B278 end;
  B278:
    D.Words[D.Check(D.Frame^+7)] := 65535;
    begin D.Step(282); goto B282 end;
  B282:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(293); goto B293 end else begin D.Step(289); goto B289 end;
  B289:
    D.Words[D.Check(D.Frame^+8)] := 65535;
    begin D.Step(293); goto B293 end;
  B293:
    v1 := D.Words[D.Global(15)];
    if v1=0 then begin D.Step(302); goto B302 end else begin D.Step(296); goto B296 end;
  B296:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 or (4);
    D.Words[D.Check(Int64(v1)+2)] := v3;
    begin D.Step(302); goto B302 end;
  B302:
    v1 := D.Words[D.Global(9)];
    if v1=0 then begin D.Step(311); goto B311 end else begin D.Step(305); goto B305 end;
  B305:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 or (1);
    D.Words[D.Check(Int64(v1)+2)] := v3;
    begin D.Step(311); goto B311 end;
  B311:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(RorDWord(Cardinal(v3),12 and 31));
    v5 := D.Words[D.Global(8)];
    v6 := LongInt(RolDWord(Cardinal(v5),12 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Global(7)];
    v9 := LongInt(RolDWord(Cardinal(v8),4 and 31));
    v10 := LongInt(Int64(v7) + (v9));
    Inc(D.Words[D.Check(v2)],v10);
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := LongInt(RorDWord(Cardinal(v13),16 and 31));
    v15 := LongInt(Int64(v12) + (v14));
    D.Words[D.Check(Int64(v11)+0)] := v15;
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := LongInt(RorDWord(Cardinal(v18),16 and 31));
    v20 := LongInt(Int64(v17) + (v19));
    D.Words[D.Check(Int64(v16)+1)] := v20;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B343, B363, B399, B433;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      343: goto B343;
      363: goto B363;
      399: goto B399;
      433: goto B433;
    else D.Trap('invalid continuation') end;
  B343:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(RolDWord(Cardinal(v3),12 and 31));
    v5 := v4 and (4095);
    D.Words[D.Global(6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord((Cardinal(1)<32) and Odd(Cardinal(v7) shr (1 and 31)));
    if v8=0 then begin D.Step(399); goto B399 end else begin D.Step(363); goto B363 end;
  B363:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := v2 and (v3);
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Global(2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(RorDWord(Cardinal(v8),16 and 31));
    v10 := D.Words[D.Global(14)];
    v11 := v9 and (v10);
    v12 := D.Words[D.Global(6)];
    v13 := LongInt(Int64(v11) + (v12));
    D.Words[D.Global(4)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := D.Words[D.Global(14)];
    v17 := v15 and (v16);
    v18 := D.Words[D.Global(6)];
    v19 := LongInt(Int64(v17) - (v18));
    D.Words[D.Global(3)] := v19;
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(RorDWord(Cardinal(v21),16 and 31));
    v23 := D.Words[D.Global(14)];
    v24 := v22 and (v23);
    v25 := D.Words[D.Global(6)];
    v26 := LongInt(Int64(v24) - (v25));
    D.Words[D.Global(5)] := v26;
    begin D.Step(433); goto B433 end;
  B399:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := v2 and (v3);
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Global(2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(RorDWord(Cardinal(v8),16 and 31));
    v10 := D.Words[D.Global(14)];
    v11 := v9 and (v10);
    v12 := D.Words[D.Global(6)];
    v13 := LongInt(Int64(v11) - (v12));
    D.Words[D.Global(4)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(RorDWord(Cardinal(v15),16 and 31));
    v17 := D.Words[D.Global(14)];
    v18 := v16 and (v17);
    v19 := D.Words[D.Global(6)];
    v20 := LongInt(Int64(v18) + (v19));
    D.Words[D.Global(5)] := v20;
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    v23 := D.Words[D.Global(14)];
    v24 := v22 and (v23);
    v25 := D.Words[D.Global(6)];
    v26 := LongInt(Int64(v24) - (v25));
    D.Words[D.Global(3)] := v26;
    begin D.Step(433); goto B433 end;
  B433:
    v1 := D.Global(2);
    Dec(D.Words[D.Check(v1)],32768);
    v2 := D.Global(3);
    Dec(D.Words[D.Check(v2)],32768);
    v3 := D.Global(4);
    Dec(D.Words[D.Check(v3)],32768);
    v4 := D.Global(5);
    Dec(D.Words[D.Check(v4)],32768);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(RorDWord(Cardinal(v6),12 and 31));
    v8 := v7 and (255);
    D.Words[D.Global(8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(RorDWord(Cardinal(v10),4 and 31));
    v12 := v11 and (255);
    D.Words[D.Global(7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    v15 := Ord((Cardinal(0)<32) and Odd(Cardinal(v14) shr (0 and 31)));
    D.Words[D.Global(9)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+2)];
    v18 := Ord((Cardinal(2)<32) and Odd(Cardinal(v17) shr (2 and 31)));
    D.Words[D.Global(15)] := v18;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B484, B496, B499, B504, B509, B512, B520, B523, B526;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      484: goto B484;
      496: goto B496;
      499: goto B499;
      504: goto B504;
      509: goto B509;
      512: goto B512;
      520: goto B520;
      523: goto B523;
      526: goto B526;
    else D.Trap('invalid continuation') end;
  B484:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4=0);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(499); goto B499 end else begin D.Step(496); goto B496 end;
  B496:
    D.Trap('TRAP 72');
    Exit;
  B499:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(509); goto B509 end else begin D.Step(504); goto B504 end;
  B504:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(13)] := v2;
    begin D.Step(512); goto B512 end;
  B509:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Global(13)] := v2;
    begin D.Step(512); goto B512 end;
  B512:
    v1 := -(1);
    D.Words[D.Global(11)] := v1;
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(523); goto B523 end else begin D.Step(520); goto B520 end;
  B520:
    D.Words[D.Global(10)] := 1;
    D.ReturnFrame();
    Exit;
  B523:
    D.Words[D.Global(10)] := 0;
    PC := 526;
    D.Enter(2,D.Frame^);
    Exit;
  B526:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B527, B536, B539, B546;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      527: goto B527;
      536: goto B536;
      539: goto B539;
      546: goto B546;
    else D.Trap('invalid continuation') end;
  B527:
    v1 := D.Global(11);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(539); goto B539 end else begin D.Step(536); goto B536 end;
  B536:
    D.Words[D.Global(10)] := 1;
    D.ReturnFrame();
    Exit;
  B539:
    v1 := D.Words[D.Global(13)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Global(11)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    D.ResultWord(v4);
    PC := 546;
    D.Enter(9,D.Frame^);
    Exit;
  B546:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B547, B556, B559, B564, B571, B574, B579, B582, B596, B603, B622, B625, B629, B632, B637, B640, B645, B653;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      547: goto B547;
      556: goto B556;
      559: goto B559;
      564: goto B564;
      571: goto B571;
      574: goto B574;
      579: goto B579;
      582: goto B582;
      596: goto B596;
      603: goto B603;
      622: goto B622;
      625: goto B625;
      629: goto B629;
      632: goto B632;
      637: goto B637;
      640: goto B640;
      645: goto B645;
      653: goto B653;
    else D.Trap('invalid continuation') end;
  B547:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(12)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v3=0);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(559); goto B559 end else begin D.Step(556); goto B556 end;
  B556:
    D.Trap('TRAP 72');
    Exit;
  B559:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(596); goto B596 end else begin D.Step(564); goto B564 end;
  B564:
    v1 := D.Global(13);
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 571;
    D.Invoke(D.Target(2),4);
    Exit;
  B571:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(579); goto B579 end else begin D.Step(574); goto B574 end;
  B574:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(582); goto B582 end;
  B579:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(582); goto B582 end;
  B582:
    v1 := D.Words[D.Global(13)];
    D.Store(5);
    v2 := D.Take();
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v2);
    v3 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v3)+1)] := 6;
    v4 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    begin D.Step(645); goto B645 end;
  B596:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(645); goto B645 end else begin D.Step(603); goto B603 end;
  B603:
    v1 := D.Global(13);
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(3) * (v3));
    v5 := LongInt(Int64(3) + (v4));
    v6 := D.Words[D.Global(13)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (6));
    v9 := LongInt(Int64(3) * (v8));
    v10 := LongInt(Int64(3) + (v9));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v10);
    PC := 622;
    D.Invoke(D.Target(2),6);
    Exit;
  B622:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(629); goto B629 end else begin D.Step(625); goto B625 end;
  B625:
    D.ResultWord(3);
    PC := 629;
    D.Invoke(D.Target(3),4);
    Exit;
  B629:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(637); goto B637 end else begin D.Step(632); goto B632 end;
  B632:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(640); goto B640 end;
  B637:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(640); goto B640 end;
  B640:
    v1 := D.Words[D.Global(13)];
    v2 := LongInt(Int64(v1) + (1));
    Inc(D.Words[D.Check(v2)],6);
    begin D.Step(645); goto B645 end;
  B645:
    v1 := D.Words[D.Global(13)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Check(Int64(v2)+Int64(v4)*3);
    D.ResultWord(v5);
    PC := 653;
    D.Enter(8,D.Frame^);
    Exit;
  B653:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Global(11)] := v2;
    v3 := D.Words[D.Global(13)];
    v4 := LongInt(Int64(v3) + (2));
    Inc(D.Words[D.Check(v4)],1);
    D.Words[D.Global(10)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B663, B675, B678, B683, B689, B690, B695, B713, B716, B720, B722, B734, B743, B746, B751, B754, B762;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      663: goto B663;
      675: goto B675;
      678: goto B678;
      683: goto B683;
      689: goto B689;
      690: goto B690;
      695: goto B695;
      713: goto B713;
      716: goto B716;
      720: goto B720;
      722: goto B722;
      734: goto B734;
      743: goto B743;
      746: goto B746;
      751: goto B751;
      754: goto B754;
      762: goto B762;
    else D.Trap('invalid continuation') end;
  B663:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4=0);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(678); goto B678 end else begin D.Step(675); goto B675 end;
  B675:
    D.Trap('TRAP 72');
    Exit;
  B678:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(690); goto B690 end else begin D.Step(683); goto B683 end;
  B683:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(690); goto B690 end else begin D.Step(689); goto B689 end;
  B689:
    D.ReturnFrame();
    Exit;
  B690:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(722); goto B722 end else begin D.Step(695); goto B695 end;
  B695:
    v1 := D.Global(13);
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) * (3));
    v5 := LongInt(Int64(3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (6));
    v8 := LongInt(Int64(3) * (v7));
    v9 := LongInt(Int64(3) + (v8));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 713;
    D.Invoke(D.Target(2),6);
    Exit;
  B713:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(743); goto B743 end else begin D.Step(716); goto B716 end;
  B716:
    D.ResultWord(3);
    PC := 720;
    D.Invoke(D.Target(3),4);
    Exit;
  B720:
    begin D.Step(743); goto B743 end;
  B722:
    v1 := D.Global(13);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := LongInt(Int64(3) * (v3));
    v5 := LongInt(Int64(3) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 734;
    D.Invoke(D.Target(2),4);
    Exit;
  B734:
    v1 := D.Words[D.Global(13)];
    D.Store(5);
    v2 := D.Take();
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v2);
    v3 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    begin D.Step(743); goto B743 end;
  B743:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(751); goto B751 end else begin D.Step(746); goto B746 end;
  B746:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(754); goto B754 end;
  B751:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(754); goto B754 end;
  B754:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (6));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 762;
    D.Enter(1,D.Frame^);
    Exit;
  B762:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B763, B766, B767;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      763: goto B763;
      766: goto B766;
      767: goto B767;
    else D.Trap('invalid continuation') end;
  B763:
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(767); goto B767 end else begin D.Step(766); goto B766 end;
  B766:
    D.ReturnFrame();
    Exit;
  B767:
    v1 := D.Words[D.Global(13)];
    v2 := LongInt(Int64(v1) + (2));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(13)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Words[D.Global(11)];
    v6 := D.Check(Int64(v4)+Int64(v5)*3);
    v7 := D.Words[D.Global(13)];
    v8 := LongInt(Int64(v7) + (3));
    v9 := D.Words[D.Global(13)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Check(Int64(v8)+Int64(v10)*3);
    D.ForwardWords(v6,v11,3);
    v12 := D.Global(11);
    Dec(D.Words[D.Check(v12)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B790, B801, B804, B809, B810, B813, B823, B833, B844, B854, B871, B878, B879, B896, B899, B903, B910, B914;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      790: goto B790;
      801: goto B801;
      804: goto B804;
      809: goto B809;
      810: goto B810;
      813: goto B813;
      823: goto B823;
      833: goto B833;
      844: goto B844;
      854: goto B854;
      871: goto B871;
      878: goto B878;
      879: goto B879;
      896: goto B896;
      899: goto B899;
      903: goto B903;
      910: goto B910;
      914: goto B914;
    else D.Trap('invalid continuation') end;
  B790:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(12)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v3=0);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(804); goto B804 end else begin D.Step(801); goto B801 end;
  B801:
    D.Trap('TRAP 72');
    Exit;
  B804:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(810); goto B810 end else begin D.Step(809); goto B809 end;
  B809:
    D.ReturnFrame();
    Exit;
  B810:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(813); goto B813 end;
  B813:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 = v4);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(871); goto B871 end else begin D.Step(823); goto B823 end;
  B823:
    v1 := D.Words[D.Global(13)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(813); goto B813 end else begin D.Step(833); goto B833 end;
  B833:
    v1 := D.Words[D.Global(13)];
    v2 := LongInt(Int64(v1) + (2));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(13)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v3 = v5);
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(871); goto B871 end else begin D.Step(844); goto B844 end;
  B844:
    v1 := D.Words[D.Global(13)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Check(Int64(v2)+Int64(v4)*3);
    v6 := D.Words[D.Check(Int64(v5)+2)];
    if v6=0 then begin D.Step(833); goto B833 end else begin D.Step(854); goto B854 end;
  B854:
    v1 := D.Words[D.Global(13)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Global(13)];
    v6 := LongInt(Int64(v5) + (3));
    v7 := D.Words[D.Global(13)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Check(Int64(v6)+Int64(v8)*3);
    D.ForwardWords(v4,v9,3);
    begin D.Step(813); goto B813 end;
  B871:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(879); goto B879 end else begin D.Step(878); goto B878 end;
  B878:
    D.ReturnFrame();
    Exit;
  B879:
    v1 := D.Global(13);
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) * (3));
    v5 := LongInt(Int64(3) + (v4));
    v6 := D.Words[D.Global(13)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v7) * (3));
    v9 := LongInt(Int64(3) + (v8));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 896;
    D.Invoke(D.Target(2),6);
    Exit;
  B896:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(903); goto B903 end else begin D.Step(899); goto B899 end;
  B899:
    D.ResultWord(3);
    PC := 903;
    D.Invoke(D.Target(3),4);
    Exit;
  B903:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=0 then begin D.Step(914); goto B914 end else begin D.Step(910); goto B910 end;
  B910:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ReturnFrame();
    Exit;
  B914:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B918, B928, B932, B934, B937, B946;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      918: goto B918;
      928: goto B928;
      932: goto B932;
      934: goto B934;
      937: goto B937;
      946: goto B946;
    else D.Trap('invalid continuation') end;
  B918:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(11)] := v2;
    v3 := D.Words[D.Global(13)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(932); goto B932 end end else begin D.Step(928); goto B928 end;
  B928:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(932); goto B932 end;
  B932:
    v1 := D.Argument();
    if v1=0 then begin D.Step(937); goto B937 end else begin D.Step(934); goto B934 end;
  B934:
    D.Words[D.Global(10)] := 1;
    D.ReturnFrame();
    Exit;
  B937:
    D.Words[D.Global(10)] := 0;
    v1 := D.Words[D.Global(13)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Global(11)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    D.ResultWord(v4);
    PC := 946;
    D.Enter(9,D.Frame^);
    Exit;
  B946:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B947;
  begin
    case PC of
      947: goto B947;
    else D.Trap('invalid continuation') end;
  B947:
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    D.Words[D.Global(10)] := 1;
    D.Words[D.Global(14)] := 65535;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    44..86: Routine10;
    87..311: Routine8;
    343..433: Routine9;
    484..526: Routine1;
    527..546: Routine2;
    547..653: Routine3;
    663..762: Routine6;
    763..767: Routine4;
    790..914: Routine7;
    918..946: Routine5;
    947..947: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
