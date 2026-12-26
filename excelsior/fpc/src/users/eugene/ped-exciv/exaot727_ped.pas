unit ExAot727_ped;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/ped.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init727(var Image: TCodeModule);
procedure Run727(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init727(var Image: TCodeModule);
  const DataBytes: array[0..163] of Byte = (
    112,101,100,0,238,213,32,222,212,207,32,218,196,197,211,216,32,206,197,32,208,207,206,209,212,206,207,63,0,0,0,0,
    109,111,100,101,108,32,110,97,109,101,0,0,67,97,110,115,101,108,32,33,33,33,32,32,65,114,101,32,121,111,117,32,
    115,117,114,101,32,63,0,0,177,0,0,0,50,0,0,0,60,0,0,0,60,0,0,0,150,0,0,0,155,0,0,0,
    112,101,100,124,104,101,108,112,124,114,101,97,100,32,109,111,100,101,108,124,110,101,119,32,109,111,100,101,108,124,116,111,
    111,108,115,32,109,101,110,117,124,99,97,110,115,101,108,0,43,1,0,0,12,0,0,0,182,0,0,0,2,0,0,0,
    4,0,0,0);

  begin with Image do begin
    Name := 'ped'; Path := Name+'.pas';
    Pool := 36; Procs := 3; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 18; SetLength(Imports,12);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 398;
    Imports[1].Target := 408;
    Imports[2].Target := 405;
    Imports[3].Target := 406;
    Imports[4].Target := 420;
    Imports[5].Target := 418;
    Imports[6].Target := 407;
    Imports[7].Target := 414;
    Imports[8].Target := 0;
    Imports[9].Target := 403;
    Imports[10].Target := 401;
    Imports[11].Target := 399;
  end end;

procedure Run727(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B12, B28, B30, B38, B39, B45, B48, B50, B58, B60, B77, B84, B89, B94, B97, B101, B118, B123, B129, B148, B150, B153, B155, B166, B168, B171, B173, B177, B181;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      12: goto B12;
      28: goto B28;
      30: goto B30;
      38: goto B38;
      39: goto B39;
      45: goto B45;
      48: goto B48;
      50: goto B50;
      58: goto B58;
      60: goto B60;
      77: goto B77;
      84: goto B84;
      89: goto B89;
      94: goto B94;
      97: goto B97;
      101: goto B101;
      118: goto B118;
      123: goto B123;
      129: goto B129;
      148: goto B148;
      150: goto B150;
      153: goto B153;
      155: goto B155;
      166: goto B166;
      168: goto B168;
      171: goto B171;
      173: goto B173;
      177: goto B177;
      181: goto B181;
    else D.Trap('invalid continuation') end;
  B12:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+18;
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.ResultWord(v5);
    PC := 28;
    D.Invoke(D.Target(3),1);
    Exit;
  B28:
    v1 := D.Argument();
    if v1=0 then begin D.Step(39); goto B39 end else begin D.Step(30); goto B30 end;
  B30:
    v1 := D.ExternalWord(D.Target(3),2);
    D.ResultWord(v1);
    D.ResultWord(80);
    PC := 38;
    D.Invoke(D.Target(12),9);
    Exit;
  B38:
    D.ReturnFrame();
    Exit;
  B39:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((v1>=0) and (v1<=5));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(173); goto B173 end else begin D.Step(45); goto B45 end;
  B45:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B48:
    begin D.Step(177); goto B177 end;
  B50:
    v1 := D.Pool()+1;
    D.ResultWord(v1);
    D.ResultWord(24);
    PC := 58;
    D.Invoke(D.Target(12),9);
    Exit;
  B58:
    begin D.Step(177); goto B177 end;
  B60:
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    D.Store(5);
    v2 := D.Pool()+8;
    v3 := D.Words[D.Global(2)];
    D.ResultWord(100);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 77;
    D.Invoke(D.Target(12),6);
    Exit;
  B77:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if v2=0 then begin D.Step(177); goto B177 end else begin D.Step(84); goto B84 end;
  B84:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(97); goto B97 end else begin D.Step(89); goto B89 end;
  B89:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 94;
    D.Invoke(D.Target(2),1);
    Exit;
  B94:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    begin D.Step(118); goto B118 end;
  B97:
    D.ResultWord(4);
    PC := 101;
    D.Invoke(D.Target(1),10);
    Exit;
  B101:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Global(2)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v4)+5)] := 4800;
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v5)+6)] := 9600;
    begin D.Step(118); goto B118 end;
  B118:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(177); goto B177 end else begin D.Step(123); goto B123 end;
  B123:
    v1 := D.Global(4);
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 129;
    D.Invoke(D.Target(11),4);
    Exit;
  B129:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v3)+1)] := 2147483520;
    v4 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v4)+3)] := 2147483520;
    v5 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+2)] := 2147483520;
    v6 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v6)+4)] := 2147483520;
    v7 := D.Words[D.Global(4)];
    D.ResultWord(v7);
    PC := 148;
    D.Invoke(D.Target(5),1);
    Exit;
  B148:
    begin D.Step(177); goto B177 end;
  B150:
    PC := 153;
    D.Invoke(D.Target(7),1);
    Exit;
  B153:
    begin D.Step(177); goto B177 end;
  B155:
    v1 := D.Pool()+11;
    D.ResultWord(5);
    D.ResultWord(100);
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 166;
    D.Invoke(D.Target(12),8);
    Exit;
  B166:
    v1 := D.Argument();
    if v1=0 then begin D.Step(177); goto B177 end else begin D.Step(168); goto B168 end;
  B168:
    D.Finished^ := True;
    Exit;
  B171:
    begin D.Step(177); goto B177 end;
  B173:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B177:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 181;
    D.Invoke(D.Target(3),2);
    Exit;
  B181:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B182, B189, B196, B203, B210, B217, B224, B231, B238, B245, B252, B259, B266, B273, B280, B287, B294, B298;
  begin
    case PC of
      182: goto B182;
      189: goto B189;
      196: goto B196;
      203: goto B203;
      210: goto B210;
      217: goto B217;
      224: goto B224;
      231: goto B231;
      238: goto B238;
      245: goto B245;
      252: goto B252;
      259: goto B259;
      266: goto B266;
      273: goto B273;
      280: goto B280;
      287: goto B287;
      294: goto B294;
      298: goto B298;
    else D.Trap('invalid continuation') end;
  B182:
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 189;
    D.Invoke(D.Target(9),25);
    Exit;
  B189:
    D.ResultWord(1);
    D.ResultWord(11);
    D.ResultWord(7);
    D.ResultWord(0);
    PC := 196;
    D.Invoke(D.Target(9),25);
    Exit;
  B196:
    D.ResultWord(2);
    D.ResultWord(0);
    D.ResultWord(8);
    D.ResultWord(0);
    PC := 203;
    D.Invoke(D.Target(9),25);
    Exit;
  B203:
    D.ResultWord(3);
    D.ResultWord(8);
    D.ResultWord(8);
    D.ResultWord(8);
    PC := 210;
    D.Invoke(D.Target(9),25);
    Exit;
  B210:
    D.ResultWord(4);
    D.ResultWord(8);
    D.ResultWord(8);
    D.ResultWord(8);
    PC := 217;
    D.Invoke(D.Target(9),25);
    Exit;
  B217:
    D.ResultWord(5);
    D.ResultWord(12);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 224;
    D.Invoke(D.Target(9),25);
    Exit;
  B224:
    D.ResultWord(6);
    D.ResultWord(0);
    D.ResultWord(8);
    D.ResultWord(8);
    PC := 231;
    D.Invoke(D.Target(9),25);
    Exit;
  B231:
    D.ResultWord(7);
    D.ResultWord(12);
    D.ResultWord(12);
    D.ResultWord(0);
    PC := 238;
    D.Invoke(D.Target(9),25);
    Exit;
  B238:
    D.ResultWord(8);
    D.ResultWord(13);
    D.ResultWord(13);
    D.ResultWord(13);
    PC := 245;
    D.Invoke(D.Target(9),25);
    Exit;
  B245:
    D.ResultWord(9);
    D.ResultWord(13);
    D.ResultWord(11);
    D.ResultWord(11);
    PC := 252;
    D.Invoke(D.Target(9),25);
    Exit;
  B252:
    D.ResultWord(10);
    D.ResultWord(11);
    D.ResultWord(13);
    D.ResultWord(11);
    PC := 259;
    D.Invoke(D.Target(9),25);
    Exit;
  B259:
    D.ResultWord(11);
    D.ResultWord(13);
    D.ResultWord(13);
    D.ResultWord(13);
    PC := 266;
    D.Invoke(D.Target(9),25);
    Exit;
  B266:
    D.ResultWord(12);
    D.ResultWord(11);
    D.ResultWord(11);
    D.ResultWord(13);
    PC := 273;
    D.Invoke(D.Target(9),25);
    Exit;
  B273:
    D.ResultWord(13);
    D.ResultWord(13);
    D.ResultWord(11);
    D.ResultWord(13);
    PC := 280;
    D.Invoke(D.Target(9),25);
    Exit;
  B280:
    D.ResultWord(14);
    D.ResultWord(11);
    D.ResultWord(13);
    D.ResultWord(13);
    PC := 287;
    D.Invoke(D.Target(9),25);
    Exit;
  B287:
    D.ResultWord(15);
    D.ResultWord(13);
    D.ResultWord(13);
    D.ResultWord(13);
    PC := 294;
    D.Invoke(D.Target(9),25);
    Exit;
  B294:
    D.ResultWord(0);
    PC := 298;
    D.Invoke(D.Target(9),24);
    Exit;
  B298:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B299, B304, B318, B321;
  var v1, v2: LongInt;
  begin
    case PC of
      299: goto B299;
      304: goto B304;
      318: goto B318;
      321: goto B321;
    else D.Trap('invalid continuation') end;
  B299:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    PC := 304;
    D.Enter(2,D.Frame^);
    Exit;
  B304:
    v1 := D.Pool()+24;
    v2 := D.Token(0,1);
    D.ResultWord(4);
    D.ResultWord(100);
    D.ResultWord(v1);
    D.ResultWord(47);
    D.ResultWord(v2);
    PC := 318;
    D.Invoke(D.Target(12),2);
    Exit;
  B318:
    PC := 321;
    D.Invoke(D.Target(6),9);
    Exit;
  B321:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    12..181: Routine1;
    182..298: Routine2;
    299..321: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
