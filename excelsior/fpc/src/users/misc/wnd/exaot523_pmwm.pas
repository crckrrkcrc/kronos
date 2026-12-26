unit ExAot523_pmWM;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from wnd/pmWM.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init523(var Image: TCodeModule);
procedure Run523(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init523(var Image: TCodeModule);
  const DataBytes: array[0..131] of Byte = (
    112,109,87,77,0,0,0,0,87,77,0,0,87,77,0,0,87,77,0,0,87,77,46,84,82,75,0,0,87,77,0,0,
    87,77,0,0,87,77,46,84,82,75,0,0,87,77,46,84,82,75,0,0,87,77,46,84,82,75,0,0,87,77,46,84,
    82,75,0,0,87,77,46,84,82,75,0,0,87,77,46,84,82,75,0,0,225,1,0,0,68,0,0,0,121,0,0,0,
    148,0,0,0,162,0,0,0,186,0,0,0,131,1,0,0,219,1,0,0,40,0,0,0,66,0,0,0,4,0,0,0,
    6,0,0,0);

  begin with Image do begin
    Name := 'pmWM'; Path := Name+'.pas';
    Pool := 21; Procs := 10; Code := Procs;
    Multi := 1; Extra := 6;
    Globals := 13; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 6;
    Imports[1].Target := 72;
    Imports[2].Target := 520;
    Imports[3].Target := 66;
    Imports[4].Target := 67;
    Imports[5].Target := 68;
    Imports[6].Target := 524;
  end end;

procedure Run523(var PC: Integer; const D: TDirectContext);
  procedure Routine8;
  label B40, B53, B58, B65;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      40: goto B40;
      53: goto B53;
      58: goto B58;
      65: goto B65;
    else D.Trap('invalid continuation') end;
  B40:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+2;
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(v4);
    PC := 53;
    D.Invoke(D.Target(1),28);
    Exit;
  B53:
    v1 := D.ExternalWord(D.Target(1),2);
    if v1=0 then begin D.ResultWord(0); begin D.Step(65); goto B65 end end else begin D.Step(58); goto B58 end;
  B58:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 1853312343);
    D.ResultWord(v2);
    begin D.Step(65); goto B65 end;
  B65:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B66;
  var v1: LongInt;
  begin
    case PC of
      66: goto B66;
    else D.Trap('invalid continuation') end;
  B66:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B68, B81, B86, B95, B96, B109, B120;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      68: goto B68;
      81: goto B81;
      86: goto B86;
      95: goto B95;
      96: goto B96;
      109: goto B109;
      120: goto B120;
    else D.Trap('invalid continuation') end;
  B68:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+3;
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(v4);
    PC := 81;
    D.Invoke(D.Target(1),28);
    Exit;
  B81:
    v1 := D.ExternalWord(D.Target(1),2);
    if v1=0 then begin D.Step(96); goto B96 end else begin D.Step(86); goto B86 end;
  B86:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1853312343);
    if v2=0 then begin D.Step(96); goto B96 end else begin D.Step(95); goto B95 end;
  B95:
    D.ReturnFrame();
    Exit;
  B96:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+4;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(1853312343);
    PC := 109;
    D.Invoke(D.Target(1),27);
    Exit;
  B109:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+5;
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(v3);
    PC := 120;
    D.Invoke(D.Target(1),27);
    Exit;
  B120:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B121, B131, B139, B147;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      121: goto B121;
      131: goto B131;
      139: goto B139;
      147: goto B147;
    else D.Trap('invalid continuation') end;
  B121:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+7;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 131;
    D.Invoke(D.Target(1),27);
    Exit;
  B131:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+8;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 139;
    D.Invoke(D.Target(1),29);
    Exit;
  B139:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+9;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 147;
    D.Invoke(D.Target(1),29);
    Exit;
  B147:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B148, B161;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      148: goto B148;
      161: goto B161;
    else D.Trap('invalid continuation') end;
  B148:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Pool()+11;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(6);
    D.ResultWord(v5);
    PC := 161;
    D.Invoke(D.Target(1),27);
    Exit;
  B161:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B162, B175, B180, B182;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      162: goto B162;
      175: goto B175;
      180: goto B180;
      182: goto B182;
    else D.Trap('invalid continuation') end;
  B162:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+13;
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(v4);
    PC := 175;
    D.Invoke(D.Target(1),28);
    Exit;
  B175:
    v1 := D.ExternalWord(D.Target(1),2);
    if v1=0 then begin D.Step(182); goto B182 end else begin D.Step(180); goto B180 end;
  B180:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B182:
    v1 := D.Token(0,9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B186, B198, B211, B216, B220, B221, B230, B233, B236, B246, B250, B267, B296, B300, B306, B308, B311, B323, B338, B343, B347, B351, B356, B358, B360, B373, B378, B382;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      186: goto B186;
      198: goto B198;
      211: goto B211;
      216: goto B216;
      220: goto B220;
      221: goto B221;
      230: goto B230;
      233: goto B233;
      236: goto B236;
      246: goto B246;
      250: goto B250;
      267: goto B267;
      296: goto B296;
      300: goto B300;
      306: goto B306;
      308: goto B308;
      311: goto B311;
      323: goto B323;
      338: goto B338;
      343: goto B343;
      347: goto B347;
      351: goto B351;
      356: goto B356;
      358: goto B358;
      360: goto B360;
      373: goto B373;
      378: goto B378;
      382: goto B382;
    else D.Trap('invalid continuation') end;
  B186:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Global(2)] := 0;
    v2 := D.Words[D.Global(3)];
    if v2=0 then begin D.Step(221); goto B221 end else begin D.Step(198); goto B198 end;
  B198:
    D.Words[D.Global(3)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Pool()+15;
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(v4);
    PC := 211;
    D.Invoke(D.Target(1),28);
    Exit;
  B211:
    v1 := D.ExternalWord(D.Target(1),2);
    if v1=0 then begin D.Step(220); goto B220 end else begin D.Step(216); goto B216 end;
  B216:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    PC := 220;
    D.IndirectCall();
    Exit;
  B220:
    D.ReturnFrame();
    Exit;
  B221:
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 230;
    D.Invoke(D.Target(1),24);
    Exit;
  B230:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    PC := 233;
    D.Enter(8,D.Frame^);
    Exit;
  B233:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(250); goto B250 end else begin D.Step(236); goto B236 end;
  B236:
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 20;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 246;
    D.Invoke(D.Target(5),2);
    Exit;
  B246:
    D.Release(1);
    begin D.Step(382); goto B382 end;
  B250:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(6),4);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Reserve(1);
    D.Words[D.Check(Int64(v4)+0)] := 20;
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 267;
    D.Invoke(D.Target(5),2);
    Exit;
  B267:
    D.Release(1);
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(6),4);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := v5 xor (v7);
    D.Words[D.Check(Int64(v4)+2)] := v8;
    v9 := D.Words[D.Global(4)];
    v10 := D.ExternalWord(D.Target(5),6);
    D.Words[D.Check(Int64(v9)+3)] := v10;
    v11 := D.Words[D.Global(4)];
    v12 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v11)+4)] := v12;
    PC := 296;
    D.Invoke(D.Target(7),5);
    Exit;
  B296:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(308); goto B308 end else begin D.Step(300); goto B300 end;
  B300:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 306;
    D.Invoke(D.Target(7),1);
    Exit;
  B306:
    begin D.Step(311); goto B311 end;
  B308:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    begin D.Step(311); goto B311 end;
  B311:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.ExternalWord(D.Target(5),6);
    v4 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 323;
    D.Invoke(D.Target(1),24);
    Exit;
  B323:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+17;
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(v4);
    PC := 338;
    D.Invoke(D.Target(1),28);
    Exit;
  B338:
    v1 := D.ExternalWord(D.Target(1),2);
    if v1=0 then begin D.Step(347); goto B347 end else begin D.Step(343); goto B343 end;
  B343:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    PC := 347;
    D.IndirectCall();
    Exit;
  B347:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(382); goto B382 end else begin D.Step(351); goto B351 end;
  B351:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(382); goto B382 end else begin D.Step(356); goto B356 end;
  B356:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 358;
    D.Enter(8,D.Frame^);
    Exit;
  B358:
    v1 := D.Argument();
    if v1=0 then begin D.Step(382); goto B382 end else begin D.Step(360); goto B360 end;
  B360:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Pool()+19;
    v5 := D.Check(D.Frame^+7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(6);
    D.ResultWord(v5);
    PC := 373;
    D.Invoke(D.Target(1),28);
    Exit;
  B373:
    v1 := D.ExternalWord(D.Target(1),2);
    if v1=0 then begin D.Step(382); goto B382 end else begin D.Step(378); goto B378 end;
  B378:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    PC := 382;
    D.IndirectCall();
    Exit;
  B382:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    D.ForwardWords(v1,v2,6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B387, B393, B400, B417, B446, B450, B456, B458, B461, B472;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      387: goto B387;
      393: goto B393;
      400: goto B400;
      417: goto B417;
      446: goto B446;
      450: goto B450;
      456: goto B456;
      458: goto B458;
      461: goto B461;
      472: goto B472;
    else D.Trap('invalid continuation') end;
  B387:
    v1 := D.Argument();
    D.Store(v1);
    D.Words[D.Global(2)] := 1;
    v2 := D.Words[D.Global(3)];
    if v2=0 then begin D.Step(400); goto B400 end else begin D.Step(393); goto B393 end;
  B393:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    D.ForwardWords(v1,v2,6);
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  B400:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),4);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Reserve(1);
    D.Words[D.Check(Int64(v4)+0)] := 20;
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 417;
    D.Invoke(D.Target(5),2);
    Exit;
  B417:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),4);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := v5 xor (v7);
    D.Words[D.Check(Int64(v4)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.ExternalWord(D.Target(5),6);
    D.Words[D.Check(Int64(v9)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v11)+4)] := v12;
    PC := 446;
    D.Invoke(D.Target(7),5);
    Exit;
  B446:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(458); goto B458 end else begin D.Step(450); goto B450 end;
  B450:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 456;
    D.Invoke(D.Target(7),1);
    Exit;
  B456:
    begin D.Step(461); goto B461 end;
  B458:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    begin D.Step(461); goto B461 end;
  B461:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.ExternalWord(D.Target(5),6);
    v3 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 472;
    D.Invoke(D.Target(1),24);
    Exit;
  B472:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B475, B478, B480;
  var v1: LongInt;
  begin
    case PC of
      475: goto B475;
      478: goto B478;
      480: goto B480;
    else D.Trap('invalid continuation') end;
  B475:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(480); goto B480 end else begin D.Step(478); goto B478 end;
  B478:
    D.Words[D.Global(3)] := 1;
    begin D.Step(480); goto B480 end;
  B480:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B481;
  begin
    case PC of
      481: goto B481;
    else D.Trap('invalid continuation') end;
  B481:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    40..65: Routine8;
    66..66: Routine9;
    68..120: Routine1;
    121..147: Routine2;
    148..161: Routine3;
    162..182: Routine4;
    186..382: Routine5;
    387..472: Routine6;
    475..480: Routine7;
    481..481: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
