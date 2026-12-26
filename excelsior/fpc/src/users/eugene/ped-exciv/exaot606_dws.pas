unit ExAot606_DWS;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/DWS.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init606(var Image: TCodeModule);
procedure Run606(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init606(var Image: TCodeModule);
  const DataBytes: array[0..503] of Byte = (
    68,87,83,0,92,110,92,110,87,83,32,32,32,61,32,37,54,100,32,37,54,100,92,110,0,0,0,0,80,84,32,32,
    32,61,32,37,54,100,32,37,54,100,32,37,54,100,92,110,0,0,0,0,66,117,115,121,32,61,32,37,54,100,32,37,
    54,100,92,110,0,0,0,0,86,105,97,115,32,61,32,37,54,100,32,37,54,100,92,110,0,0,0,0,80,105,112,101,
    32,61,32,37,54,100,32,37,54,100,92,110,0,0,0,0,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,
    45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,92,
    110,0,0,0,77,97,114,107,32,61,32,37,54,100,92,110,0,0,0,0,77,97,114,107,48,61,32,37,54,100,92,110,
    0,0,0,0,66,117,115,121,83,61,32,37,54,100,92,110,0,0,0,0,66,117,115,121,86,61,32,37,54,100,92,110,
    0,0,0,0,80,105,112,101,86,61,32,37,54,100,92,110,0,0,0,0,70,114,101,101,83,61,32,37,54,100,92,110,
    0,0,0,0,70,114,101,101,86,61,32,37,54,100,92,110,0,0,0,0,67,97,108,108,32,61,32,37,54,100,92,110,
    0,0,0,0,68,87,83,32,115,105,122,101,32,61,32,37,100,92,110,0,123,8,0,0,182,8,0,0,182,8,0,0,
    182,8,0,0,170,8,0,0,182,9,0,0,113,1,0,0,128,1,0,0,142,1,0,0,160,1,0,0,180,1,0,0,
    198,1,0,0,233,1,0,0,9,2,0,0,111,9,0,0,15,3,0,0,104,8,0,0,183,8,0,0,30,9,0,0,
    136,0,0,0,217,1,0,0,248,1,0,0,24,2,0,0,41,2,0,0,108,3,0,0,200,3,0,0,213,3,0,0,
    226,3,0,0,195,6,0,0,219,6,0,0,31,7,0,0,51,7,0,0,69,7,0,0,131,7,0,0,185,7,0,0,
    202,7,0,0,245,7,0,0,27,8,0,0,65,8,0,0,24,0,0,0,30,0,0,0,21,0,0,0,44,1,0,0,
    20,0,0,0,44,1,0,0,6,0,0,0,32,0,0,0,4,0,0,0,6,0,0,0);

  begin with Image do begin
    Name := 'DWS'; Path := Name+'.pas';
    Pool := 82; Procs := 34; Code := Procs;
    Multi := 5; Extra := 668;
    Globals := 40; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 0;
    Imports[2].Target := 407;
    Imports[3].Target := 414;
    Imports[4].Target := 419;
    Imports[5].Target := 418;
    Imports[6].Target := 408;
    Imports[7].Target := 402;
    Imports[8].Target := 849;
    Imports[9].Target := 847;
    Imports[10].Target := 399;
  end end;

procedure Run606(var PC: Integer; const D: TDirectContext);
  procedure Routine14;
  label B136, B153, B175, B194, B213, B232, B245, B258, B273, B288, B303, B318, B334, B350, B366;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      136: goto B136;
      153: goto B153;
      175: goto B175;
      194: goto B194;
      213: goto B213;
      232: goto B232;
      245: goto B245;
      258: goto B258;
      273: goto B273;
      288: goto B288;
      303: goto B303;
      318: goto B318;
      334: goto B334;
      350: goto B350;
      366: goto B366;
    else D.Trap('invalid continuation') end;
  B136:
    v1 := D.Pool()+1;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Store(v4);
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 153;
    D.Invoke(D.Target(3),12);
    Exit;
  B153:
    D.Release(2);
    v1 := D.Pool()+7;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Store(v4);
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Store(v6);
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 175;
    D.Invoke(D.Target(3),12);
    Exit;
  B175:
    D.Release(3);
    v1 := D.Pool()+13;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Store(v4);
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 194;
    D.Invoke(D.Target(3),12);
    Exit;
  B194:
    D.Release(2);
    v1 := D.Pool()+18;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Store(v4);
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 213;
    D.Invoke(D.Target(3),12);
    Exit;
  B213:
    D.Release(2);
    v1 := D.Pool()+23;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Store(v4);
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 232;
    D.Invoke(D.Target(3),12);
    Exit;
  B232:
    D.Release(2);
    v1 := D.Pool()+28;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(49);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 245;
    D.Invoke(D.Target(3),12);
    Exit;
  B245:
    v1 := D.Pool()+41;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 258;
    D.Invoke(D.Target(3),12);
    Exit;
  B258:
    D.Release(1);
    v1 := D.Pool()+45;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 273;
    D.Invoke(D.Target(3),12);
    Exit;
  B273:
    D.Release(1);
    v1 := D.Pool()+49;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 288;
    D.Invoke(D.Target(3),12);
    Exit;
  B288:
    D.Release(1);
    v1 := D.Pool()+53;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 303;
    D.Invoke(D.Target(3),12);
    Exit;
  B303:
    D.Release(1);
    v1 := D.Pool()+57;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 318;
    D.Invoke(D.Target(3),12);
    Exit;
  B318:
    D.Release(1);
    v1 := D.Pool()+61;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 334;
    D.Invoke(D.Target(3),12);
    Exit;
  B334:
    D.Release(1);
    v1 := D.Pool()+65;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 350;
    D.Invoke(D.Target(3),12);
    Exit;
  B350:
    D.Release(1);
    v1 := D.Pool()+69;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 366;
    D.Invoke(D.Target(3),12);
    Exit;
  B366:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B369;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      369: goto B369;
    else D.Trap('invalid continuation') end;
  B369:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(6)];
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Bytes[D.ByteIndex(v9,v10)];
    D.ResultWord(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B384;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      384: goto B384;
    else D.Trap('invalid continuation') end;
  B384:
    D.SaveValues();
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) + (1));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v7,v8)] := Byte(v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B398;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      398: goto B398;
    else D.Trap('invalid continuation') end;
  B398:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(Int64(v3) + (2));
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := SarLongInt(v6,2 and 31);
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := SarLongInt(v9,2 and 31);
    v11 := D.Words[D.Check(Int64(v8)+(v10))];
    D.ResultWord(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B416;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      416: goto B416;
    else D.Trap('invalid continuation') end;
  B416:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := LongInt(Int64(v4) + (3));
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := SarLongInt(v7,2 and 31);
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := SarLongInt(v10,2 and 31);
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+(v11))] := v12;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B436;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      436: goto B436;
    else D.Trap('invalid continuation') end;
  B436:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(Int64(v3) + (4));
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := SarLongInt(v6,2 and 31);
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := SarLongInt(v9,2 and 31);
    v11 := LongInt(Int64(v8) + (v10));
    D.ResultWord(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B454;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      454: goto B454;
    else D.Trap('invalid continuation') end;
  B454:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := LongInt(Int64(v4) + (5));
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(2) + (v7));
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v9)+(v10))];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Bytes[D.ByteIndex(v11,v12)];
    D.ResultWord(v13);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B473;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      473: goto B473;
    else D.Trap('invalid continuation') end;
  B473:
    D.SaveValues();
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) + (8));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(2) + (v4));
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v8,v9)] := Byte(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B489;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      489: goto B489;
    else D.Trap('invalid continuation') end;
  B489:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(Int64(v3) + (6));
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Bytes[D.ByteIndex(v8,v9)];
    D.ResultWord(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B504;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      504: goto B504;
    else D.Trap('invalid continuation') end;
  B504:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := LongInt(Int64(v4) + (9));
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v9,v10)] := Byte(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B521;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      521: goto B521;
    else D.Trap('invalid continuation') end;
  B521:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(Int64(v3) + (7));
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Bytes[D.ByteIndex(v8,v9)];
    D.ResultWord(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B536;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      536: goto B536;
    else D.Trap('invalid continuation') end;
  B536:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := LongInt(Int64(v4) + (10));
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v9,v10)] := Byte(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B553, B563, B564, B571, B574, B600, B607, B622, B631, B652, B665, B674, B683, B705, B720, B727, B742, B757, B766, B780;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      553: goto B553;
      563: goto B563;
      564: goto B564;
      571: goto B571;
      574: goto B574;
      600: goto B600;
      607: goto B607;
      622: goto B622;
      631: goto B631;
      652: goto B652;
      665: goto B665;
      674: goto B674;
      683: goto B683;
      705: goto B705;
      720: goto B720;
      727: goto B727;
      742: goto B742;
      757: goto B757;
      766: goto B766;
      780: goto B780;
    else D.Trap('invalid continuation') end;
  B553:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v2 := D.Words[D.Global(7)];
    if v2=0 then begin D.Step(564); goto B564 end else begin D.Step(563); goto B563 end;
  B563:
    PC := 564;
    D.Enter(10,D.Frame^);
    Exit;
  B564:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(574); goto B574 end else begin D.Step(571); goto B571 end;
  B571:
    D.Trap('TRAP 72');
    Exit;
  B574:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := KronosDivide(v2,24,kdDiv);
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(2)] := v4;
    v5 := LongInt(Int64(v4) + (3));
    v6 := SarLongInt(v5,2 and 31);
    D.Words[D.Global(8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := KronosDivide(v8,24,kdDiv);
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Global(3)] := v10;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 5;
    begin D.Step(600); goto B600 end;
  B600:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(3)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 607;
    D.Invoke(D.Target(5),4);
    Exit;
  B607:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Global(3)];
    Inc(D.Words[D.Check(v1)],v2);
    D.Words[D.Check(D.Frame^+7)] := 0;
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(674); goto B674 end else begin D.Step(622); goto B622 end;
  B622:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Global(8)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 631;
    D.Invoke(D.Target(5),4);
    Exit;
  B631:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Check(D.Frame^+9);
    v7 := D.Words[D.Global(8)];
    Inc(D.Words[D.Check(v6)],v7);
    D.Words[D.Check(D.Frame^+6)] := 0;
    v8 := D.Words[D.Global(8)];
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(D.Frame^+12)] := v9;
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(665); goto B665 end else begin D.Step(652); goto B652 end;
  B652:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(652); goto B652 end else begin D.Step(665); goto B665 end;
  B665:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(622); goto B622 end else begin D.Step(674); goto B674 end;
  B674:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(600); goto B600 end else begin D.Step(683); goto B683 end;
  B683:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) - (1));
    v4 := SarLongInt(v3,2 and 31);
    D.Words[D.Global(10)] := v4;
    v5 := D.Words[D.Global(3)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := LongInt(Int64(v6) - (1));
    v8 := SarLongInt(v7,2 and 31);
    D.Words[D.Global(9)] := v8;
    v9 := D.Global(5);
    v10 := D.Words[D.Global(9)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 705;
    D.Invoke(D.Target(5),4);
    Exit;
  B705:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Global(9)];
    Inc(D.Words[D.Check(v1)],v2);
    D.Words[D.Check(D.Frame^+7)] := 0;
    v3 := D.Words[D.Global(9)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(766); goto B766 end else begin D.Step(720); goto B720 end;
  B720:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 727;
    D.Invoke(D.Target(5),4);
    Exit;
  B727:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Global(10)];
    Inc(D.Words[D.Check(v1)],v2);
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Global(10)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(757); goto B757 end else begin D.Step(742); goto B742 end;
  B742:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+(v4))] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(742); goto B742 end else begin D.Step(757); goto B757 end;
  B757:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(720); goto B720 end else begin D.Step(766); goto B766 end;
  B766:
    D.Words[D.Global(7)] := 1;
    v1 := D.Pool()+73;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 780;
    D.Invoke(D.Target(3),12);
    Exit;
  B780:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B783, B789, B790, B803, B810, B819, B825, B829, B840, B849, B858, B865, B874, B875;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      783: goto B783;
      789: goto B789;
      790: goto B790;
      803: goto B803;
      810: goto B810;
      819: goto B819;
      825: goto B825;
      829: goto B829;
      840: goto B840;
      849: goto B849;
      858: goto B858;
      865: goto B865;
      874: goto B874;
      875: goto B875;
    else D.Trap('invalid continuation') end;
  B783:
    D.Reserve(4);
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(790); goto B790 end else begin D.Step(789); goto B789 end;
  B789:
    D.ReturnFrame();
    Exit;
  B790:
    D.Words[D.Global(7)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(819); goto B819 end else begin D.Step(803); goto B803 end;
  B803:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 810;
    D.Invoke(D.Target(5),5);
    Exit;
  B810:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(803); goto B803 end else begin D.Step(819); goto B819 end;
  B819:
    v1 := D.Global(5);
    v2 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 825;
    D.Invoke(D.Target(5),5);
    Exit;
  B825:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 5;
    begin D.Step(829); goto B829 end;
  B829:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(858); goto B858 end else begin D.Step(840); goto B840 end;
  B840:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Global(8)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 849;
    D.Invoke(D.Target(5),5);
    Exit;
  B849:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(840); goto B840 end else begin D.Step(858); goto B858 end;
  B858:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(3)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 865;
    D.Invoke(D.Target(5),5);
    Exit;
  B865:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(829); goto B829 end else begin D.Step(874); goto B874 end;
  B874:
    PC := 875;
    D.Enter(14,D.Frame^);
    Exit;
  B875:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B876, B884, B895, B921, B930, B941, B967;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      876: goto B876;
      884: goto B884;
      895: goto B895;
      921: goto B921;
      930: goto B930;
      941: goto B941;
      967: goto B967;
    else D.Trap('invalid continuation') end;
  B876:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(884); goto B884 end;
  B884:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(921); goto B921 end else begin D.Step(895); goto B895 end;
  B895:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Global(8)];
    v10 := LongInt(Int64(v9) - (1));
    D.ForwardWords(v7,v8,v10);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(895); goto B895 end else begin D.Step(921); goto B921 end;
  B921:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(884); goto B884 end else begin D.Step(930); goto B930 end;
  B930:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(967); goto B967 end else begin D.Step(941); goto B941 end;
  B941:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Global(5)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v8)+(v9))];
    v11 := D.Words[D.Global(10)];
    v12 := LongInt(Int64(v11) - (1));
    D.ForwardWords(v7,v10,v12);
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(941); goto B941 end else begin D.Step(967); goto B967 end;
  B967:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B968, B977, B979;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      968: goto B968;
      977: goto B977;
      979: goto B979;
    else D.Trap('invalid continuation') end;
  B968:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(979); goto B979 end else begin D.Step(977); goto B977 end;
  B977:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B979:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B981, B990, B992;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      981: goto B981;
      990: goto B990;
      992: goto B992;
    else D.Trap('invalid continuation') end;
  B981:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(992); goto B992 end else begin D.Step(990); goto B990 end;
  B990:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B992:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B994, B1041, B1049, B1057, B1065, B1074, B1079, B1081, B1089, B1094, B1097, B1104, B1145, B1147, B1152, B1154, B1159, B1163, B1168, B1172, B1183, B1192, B1201, B1211, B1218, B1224, B1231, B1237, B1247, B1249, B1259, B1279, B1285, B1292, B1298, B1305, B1311, B1321, B1331, B1332, B1373, B1375, B1380, B1382, B1387, B1391, B1396, B1400, B1410, B1419, B1428, B1438, B1445, B1451, B1458, B1464, B1474, B1476, B1486, B1506, B1512, B1519, B1525, B1532, B1538, B1548, B1558, B1559, B1565, B1579, B1591, B1605, B1621, B1631, B1651, B1657, B1663, B1671, B1676, B1681, B1686, B1691, B1698, B1710, B1720, B1730;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      994: goto B994;
      1041: goto B1041;
      1049: goto B1049;
      1057: goto B1057;
      1065: goto B1065;
      1074: goto B1074;
      1079: goto B1079;
      1081: goto B1081;
      1089: goto B1089;
      1094: goto B1094;
      1097: goto B1097;
      1104: goto B1104;
      1145: goto B1145;
      1147: goto B1147;
      1152: goto B1152;
      1154: goto B1154;
      1159: goto B1159;
      1163: goto B1163;
      1168: goto B1168;
      1172: goto B1172;
      1183: goto B1183;
      1192: goto B1192;
      1201: goto B1201;
      1211: goto B1211;
      1218: goto B1218;
      1224: goto B1224;
      1231: goto B1231;
      1237: goto B1237;
      1247: goto B1247;
      1249: goto B1249;
      1259: goto B1259;
      1279: goto B1279;
      1285: goto B1285;
      1292: goto B1292;
      1298: goto B1298;
      1305: goto B1305;
      1311: goto B1311;
      1321: goto B1321;
      1331: goto B1331;
      1332: goto B1332;
      1373: goto B1373;
      1375: goto B1375;
      1380: goto B1380;
      1382: goto B1382;
      1387: goto B1387;
      1391: goto B1391;
      1396: goto B1396;
      1400: goto B1400;
      1410: goto B1410;
      1419: goto B1419;
      1428: goto B1428;
      1438: goto B1438;
      1445: goto B1445;
      1451: goto B1451;
      1458: goto B1458;
      1464: goto B1464;
      1474: goto B1474;
      1476: goto B1476;
      1486: goto B1486;
      1506: goto B1506;
      1512: goto B1512;
      1519: goto B1519;
      1525: goto B1525;
      1532: goto B1532;
      1538: goto B1538;
      1548: goto B1548;
      1558: goto B1558;
      1559: goto B1559;
      1565: goto B1565;
      1579: goto B1579;
      1591: goto B1591;
      1605: goto B1605;
      1621: goto B1621;
      1631: goto B1631;
      1651: goto B1651;
      1657: goto B1657;
      1663: goto B1663;
      1671: goto B1671;
      1676: goto B1676;
      1681: goto B1681;
      1686: goto B1686;
      1691: goto B1691;
      1698: goto B1698;
      1710: goto B1710;
      1720: goto B1720;
      1730: goto B1730;
    else D.Trap('invalid continuation') end;
  B994:
    D.SaveValues();
    D.Reserve(19);
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := D.ExternalWord(D.Target(4),3);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+18)] := v6;
    v7 := D.ExternalWord(D.Target(4),4);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v7) - (v8));
    D.Words[D.Check(D.Frame^+19)] := v9;
    v10 := D.ExternalWord(D.Target(4),5);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v10) - (v11));
    D.Words[D.Check(D.Frame^+20)] := v12;
    v13 := D.ExternalWord(D.Target(4),6);
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := LongInt(Int64(v13) + (v14));
    D.Words[D.Check(D.Frame^+12)] := v15;
    v16 := LongInt(Int64(v15) * (v15));
    D.Words[D.Check(D.Frame^+13)] := v16;
    v17 := D.Words[D.Check(D.Frame^+17)];
    v18 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v17);
    D.ResultWord(v18);
    PC := 1041;
    D.Enter(20,D.Frame^);
    Exit;
  B1041:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+21)] := v1;
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1049;
    D.Enter(21,D.Frame^);
    Exit;
  B1049:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1057;
    D.Enter(20,D.Frame^);
    Exit;
  B1057:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+23)] := v1;
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1065;
    D.Enter(21,D.Frame^);
    Exit;
  B1065:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+24)] := v1;
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1079); goto B1079 end end else begin D.Step(1074); goto B1074 end;
  B1074:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(1079); goto B1079 end;
  B1079:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1094); goto B1094 end end else begin D.Step(1081); goto B1081 end;
  B1081:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1559); goto B1559 end else begin D.Step(1089); goto B1089 end;
  B1089:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(1094); goto B1094 end;
  B1094:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1559); goto B1559 end else begin D.Step(1097); goto B1097 end;
  B1097:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1332); goto B1332 end else begin D.Step(1104); goto B1104 end;
  B1104:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3)+23);
    v5 := KronosDivide(v4,24,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := KronosDivide(v8,24,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+23)];
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := LongInt(Int64(v12)+23);
    v14 := KronosDivide(v13,24,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v14;
    v15 := D.Words[D.Check(D.Frame^+24)];
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := LongInt(Int64(v15) + (v16));
    v18 := KronosDivide(v17,24,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v18;
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := Ord(v19 < 0);
    if v20=0 then begin D.Step(1147); goto B1147 end else begin D.Step(1145); goto B1145 end;
  B1145:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1147); goto B1147 end;
  B1147:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1154); goto B1154 end else begin D.Step(1152); goto B1152 end;
  B1152:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1154); goto B1154 end;
  B1154:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1163); goto B1163 end else begin D.Step(1159); goto B1159 end;
  B1159:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(1163); goto B1163 end;
  B1163:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1172); goto B1172 end else begin D.Step(1168); goto B1168 end;
  B1168:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(1172); goto B1172 end;
  B1172:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+25)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1558); goto B1558 end else begin D.Step(1183); goto B1183 end;
  B1183:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) * (24));
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1249); goto B1249 end else begin D.Step(1192); goto B1192 end;
  B1192:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) * (24));
    v3 := D.Words[D.Check(D.Frame^+24)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(1249); goto B1249 end else begin D.Step(1201); goto B1201 end;
  B1201:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+26)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1321); goto B1321 end else begin D.Step(1211); goto B1211 end;
  B1211:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := 1 and (v1);
    if v2=0 then begin D.Step(1224); goto B1224 end else begin D.Step(1218); goto B1218 end;
  B1218:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1224;
    D.IndirectCall();
    Exit;
  B1224:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := 2 and (v1);
    if v2=0 then begin D.Step(1237); goto B1237 end else begin D.Step(1231); goto B1231 end;
  B1231:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1237;
    D.IndirectCall();
    Exit;
  B1237:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1211); goto B1211 end else begin D.Step(1247); goto B1247 end;
  B1247:
    begin D.Step(1321); goto B1321 end;
  B1249:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+26)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1321); goto B1321 end else begin D.Step(1259); goto B1259 end;
  B1259:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := LongInt(Int64(v5) * (24));
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := LongInt(Int64(v7) * (24));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1279;
    D.Invoke(D.Target(7),13);
    Exit;
  B1279:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := Ord(v2 <= v1);
    if v3=0 then begin D.Step(1311); goto B1311 end else begin D.Step(1285); goto B1285 end;
  B1285:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := 1 and (v1);
    if v2=0 then begin D.Step(1298); goto B1298 end else begin D.Step(1292); goto B1292 end;
  B1292:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1298;
    D.IndirectCall();
    Exit;
  B1298:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := 2 and (v1);
    if v2=0 then begin D.Step(1311); goto B1311 end else begin D.Step(1305); goto B1305 end;
  B1305:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1311;
    D.IndirectCall();
    Exit;
  B1311:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1259); goto B1259 end else begin D.Step(1321); goto B1321 end;
  B1321:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+25)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1183); goto B1183 end else begin D.Step(1331); goto B1331 end;
  B1331:
    D.ReturnFrame();
    Exit;
  B1332:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3)+23);
    v5 := KronosDivide(v4,24,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+22)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := KronosDivide(v8,24,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+19)];
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := LongInt(Int64(v12)+23);
    v14 := KronosDivide(v13,24,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v14;
    v15 := D.Words[D.Check(D.Frame^+19)];
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := LongInt(Int64(v15) + (v16));
    v18 := KronosDivide(v17,24,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v18;
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := Ord(v19 < 0);
    if v20=0 then begin D.Step(1375); goto B1375 end else begin D.Step(1373); goto B1373 end;
  B1373:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1375); goto B1375 end;
  B1375:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1382); goto B1382 end else begin D.Step(1380); goto B1380 end;
  B1380:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1382); goto B1382 end;
  B1382:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1391); goto B1391 end else begin D.Step(1387); goto B1387 end;
  B1387:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(1391); goto B1391 end;
  B1391:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1400); goto B1400 end else begin D.Step(1396); goto B1396 end;
  B1396:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(1400); goto B1400 end;
  B1400:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+25)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1558); goto B1558 end else begin D.Step(1410); goto B1410 end;
  B1410:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) * (24));
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1476); goto B1476 end else begin D.Step(1419); goto B1419 end;
  B1419:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) * (24));
    v3 := D.Words[D.Check(D.Frame^+22)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(1476); goto B1476 end else begin D.Step(1428); goto B1428 end;
  B1428:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+26)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1548); goto B1548 end else begin D.Step(1438); goto B1438 end;
  B1438:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := 1 and (v1);
    if v2=0 then begin D.Step(1451); goto B1451 end else begin D.Step(1445); goto B1445 end;
  B1445:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1451;
    D.IndirectCall();
    Exit;
  B1451:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := 2 and (v1);
    if v2=0 then begin D.Step(1464); goto B1464 end else begin D.Step(1458); goto B1458 end;
  B1458:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1464;
    D.IndirectCall();
    Exit;
  B1464:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1438); goto B1438 end else begin D.Step(1474); goto B1474 end;
  B1474:
    begin D.Step(1548); goto B1548 end;
  B1476:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+26)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1548); goto B1548 end else begin D.Step(1486); goto B1486 end;
  B1486:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := LongInt(Int64(v5) * (24));
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := LongInt(Int64(v7) * (24));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1506;
    D.Invoke(D.Target(7),13);
    Exit;
  B1506:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := Ord(v2 <= v1);
    if v3=0 then begin D.Step(1538); goto B1538 end else begin D.Step(1512); goto B1512 end;
  B1512:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := 1 and (v1);
    if v2=0 then begin D.Step(1525); goto B1525 end else begin D.Step(1519); goto B1519 end;
  B1519:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1525;
    D.IndirectCall();
    Exit;
  B1525:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := 2 and (v1);
    if v2=0 then begin D.Step(1538); goto B1538 end else begin D.Step(1532); goto B1532 end;
  B1532:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1538;
    D.IndirectCall();
    Exit;
  B1538:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1486); goto B1486 end else begin D.Step(1548); goto B1548 end;
  B1548:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+25)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1410); goto B1410 end else begin D.Step(1558); goto B1558 end;
  B1558:
    D.ReturnFrame();
    Exit;
  B1559:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1565;
    D.Enter(20,D.Frame^);
    Exit;
  B1565:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := LongInt(Int64(v3)+23);
    v5 := KronosDivide(v4,24,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1579;
    D.Enter(21,D.Frame^);
    Exit;
  B1579:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (v1));
    v4 := KronosDivide(v3,24,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1591;
    D.Enter(20,D.Frame^);
    Exit;
  B1591:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := LongInt(Int64(v3)+23);
    v5 := KronosDivide(v4,24,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+19)];
    v7 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1605;
    D.Enter(21,D.Frame^);
    Exit;
  B1605:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (v1));
    v4 := KronosDivide(v3,24,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+25)] := v6;
    v7 := Ord(v5 <= v6);
    if v7=0 then begin D.Step(1730); goto B1730 end else begin D.Step(1621); goto B1621 end;
  B1621:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+26)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1720); goto B1720 end else begin D.Step(1631); goto B1631 end;
  B1631:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := LongInt(Int64(v5) * (24));
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := LongInt(Int64(v7) * (24));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1651;
    D.Invoke(D.Target(7),13);
    Exit;
  B1651:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := Ord(v2 <= v1);
    if v3=0 then begin D.Step(1710); goto B1710 end else begin D.Step(1657); goto B1657 end;
  B1657:
    D.Words[D.Check(D.Frame^+16)] := 0;
    D.Words[D.Check(D.Frame^+27)] := 1;
    begin D.Step(1663); goto B1663 end;
  B1663:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.ExternalWord(D.Target(4),8);
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(1698); goto B1698 end else begin D.Step(1671); goto B1671 end;
  B1671:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1698); goto B1698 end else begin D.Step(1676); goto B1676 end;
  B1676:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1698); goto B1698 end else begin D.Step(1681); goto B1681 end;
  B1681:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1698); goto B1698 end else begin D.Step(1686); goto B1686 end;
  B1686:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1698); goto B1698 end else begin D.Step(1691); goto B1691 end;
  B1691:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1698;
    D.IndirectCall();
    Exit;
  B1698:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+27)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1663); goto B1663 end else begin D.Step(1710); goto B1710 end;
  B1710:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1631); goto B1631 end else begin D.Step(1720); goto B1720 end;
  B1720:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+25)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1621); goto B1621 end else begin D.Step(1730); goto B1730 end;
  B1730:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1731, B1737, B1743, B1749, B1752, B1754;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1731: goto B1731;
      1737: goto B1737;
      1743: goto B1743;
      1749: goto B1749;
      1752: goto B1752;
      1754: goto B1754;
    else D.Trap('invalid continuation') end;
  B1731:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1737;
    D.Invoke(D.Target(4),1);
    Exit;
  B1737:
    v1 := D.ExternalWord(D.Target(4),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1754); goto B1754 end else begin D.Step(1743); goto B1743 end;
  B1743:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1749;
    D.Enter(22,D.Frame^);
    Exit;
  B1749:
    PC := 1752;
    D.Invoke(D.Target(4),2);
    Exit;
  B1752:
    begin D.Step(1737); goto B1737 end;
  B1754:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1755, B1764, B1770, B1777, B1796, B1801, B1806, B1811, B1817, B1820, B1822;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1755: goto B1755;
      1764: goto B1764;
      1770: goto B1770;
      1777: goto B1777;
      1796: goto B1796;
      1801: goto B1801;
      1806: goto B1806;
      1811: goto B1811;
      1817: goto B1817;
      1820: goto B1820;
      1822: goto B1822;
    else D.Trap('invalid continuation') end;
  B1755:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1764;
    D.Invoke(D.Target(4),1);
    Exit;
  B1764:
    v1 := D.ExternalWord(D.Target(4),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1822); goto B1822 end else begin D.Step(1770); goto B1770 end;
  B1770:
    v1 := D.ExternalWord(D.Target(4),7);
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1817); goto B1817 end else begin D.Step(1777); goto B1777 end;
  B1777:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := KronosDivide(v1,24,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.ExternalWord(D.Target(4),4);
    v4 := KronosDivide(v3,24,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1817); goto B1817 end else begin D.Step(1796); goto B1796 end;
  B1796:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1817); goto B1817 end else begin D.Step(1801); goto B1801 end;
  B1801:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1817); goto B1817 end else begin D.Step(1806); goto B1806 end;
  B1806:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1817); goto B1817 end else begin D.Step(1811); goto B1811 end;
  B1811:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1817;
    D.IndirectCall();
    Exit;
  B1817:
    PC := 1820;
    D.Invoke(D.Target(4),2);
    Exit;
  B1820:
    begin D.Step(1764); goto B1764 end;
  B1822:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1823, B1834, B1842;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1823: goto B1823;
      1834: goto B1834;
      1842: goto B1842;
    else D.Trap('invalid continuation') end;
  B1823:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1834;
    D.Enter(8,D.Frame^);
    Exit;
  B1834:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(4) + (v2));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := D.Argument();
    v6 := v5 or (v4);
    D.ResultWord(v6);
    PC := 1842;
    D.Enter(17,D.Frame^);
    Exit;
  B1842:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1843, B1854, B1860;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1843: goto B1843;
      1854: goto B1854;
      1860: goto B1860;
    else D.Trap('invalid continuation') end;
  B1843:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1854;
    D.Enter(8,D.Frame^);
    Exit;
  B1854:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := v2 or (16);
    D.ResultWord(v3);
    PC := 1860;
    D.Enter(17,D.Frame^);
    Exit;
  B1860:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1861, B1873, B1877, B1883, B1891, B1895, B1903, B1908, B1914, B1922;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1861: goto B1861;
      1873: goto B1873;
      1877: goto B1877;
      1883: goto B1883;
      1891: goto B1891;
      1895: goto B1895;
      1903: goto B1903;
      1908: goto B1908;
      1914: goto B1914;
      1922: goto B1922;
    else D.Trap('invalid continuation') end;
  B1861:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(4) + (v4));
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1873;
    D.Enter(8,D.Frame^);
    Exit;
  B1873:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(1922); goto B1922 end else begin D.Step(1877); goto B1877 end;
  B1877:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1883;
    D.Enter(8,D.Frame^);
    Exit;
  B1883:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(4) + (v2));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := D.Argument();
    v6 := v5 and not (v4);
    D.ResultWord(v6);
    PC := 1891;
    D.Enter(17,D.Frame^);
    Exit;
  B1891:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1895;
    D.Enter(6,D.Frame^);
    Exit;
  B1895:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1903;
    D.Enter(15,D.Frame^);
    Exit;
  B1903:
    v1 := D.ExternalWord(D.Target(4),9);
    if v1=0 then begin D.Step(1922); goto B1922 end else begin D.Step(1908); goto B1908 end;
  B1908:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1914;
    D.Enter(8,D.Frame^);
    Exit;
  B1914:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(2) + (v2));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := D.Argument();
    v6 := v5 or (v4);
    D.ResultWord(v6);
    PC := 1922;
    D.Enter(17,D.Frame^);
    Exit;
  B1922:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1923, B1933, B1937, B1943, B1949, B1955, B1960, B1965, B1971, B1976;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1923: goto B1923;
      1933: goto B1933;
      1937: goto B1937;
      1943: goto B1943;
      1949: goto B1949;
      1955: goto B1955;
      1960: goto B1960;
      1965: goto B1965;
      1971: goto B1971;
      1976: goto B1976;
    else D.Trap('invalid continuation') end;
  B1923:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ResultWord(4);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1933;
    D.Enter(8,D.Frame^);
    Exit;
  B1933:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(1976); goto B1976 end else begin D.Step(1937); goto B1937 end;
  B1937:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1943;
    D.Enter(8,D.Frame^);
    Exit;
  B1943:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := v2 and not (16);
    D.ResultWord(v3);
    PC := 1949;
    D.Enter(17,D.Frame^);
    Exit;
  B1949:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1955;
    D.Enter(7,D.Frame^);
    Exit;
  B1955:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1960;
    D.Enter(16,D.Frame^);
    Exit;
  B1960:
    v1 := D.ExternalWord(D.Target(4),9);
    if v1=0 then begin D.Step(1976); goto B1976 end else begin D.Step(1965); goto B1965 end;
  B1965:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1971;
    D.Enter(8,D.Frame^);
    Exit;
  B1971:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := v2 or (2);
    D.ResultWord(v3);
    PC := 1976;
    D.Enter(17,D.Frame^);
    Exit;
  B1976:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1977, B1988, B1993;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1977: goto B1977;
      1988: goto B1988;
      1993: goto B1993;
    else D.Trap('invalid continuation') end;
  B1977:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1988;
    D.Enter(8,D.Frame^);
    Exit;
  B1988:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := v2 or (1);
    D.ResultWord(v3);
    PC := 1993;
    D.Enter(17,D.Frame^);
    Exit;
  B1993:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1994, B2006, B2010, B2016, B2024, B2028, B2036;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1994: goto B1994;
      2006: goto B2006;
      2010: goto B2010;
      2016: goto B2016;
      2024: goto B2024;
      2028: goto B2028;
      2036: goto B2036;
    else D.Trap('invalid continuation') end;
  B1994:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(4) + (v4));
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2006;
    D.Enter(8,D.Frame^);
    Exit;
  B2006:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(2036); goto B2036 end else begin D.Step(2010); goto B2010 end;
  B2010:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2016;
    D.Enter(8,D.Frame^);
    Exit;
  B2016:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(4) + (v2));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := D.Argument();
    v6 := v5 and not (v4);
    D.ResultWord(v6);
    PC := 2024;
    D.Enter(17,D.Frame^);
    Exit;
  B2024:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2028;
    D.Enter(6,D.Frame^);
    Exit;
  B2028:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2036;
    D.Enter(15,D.Frame^);
    Exit;
  B2036:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2037, B2047, B2051, B2057, B2063, B2069, B2074;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2037: goto B2037;
      2047: goto B2047;
      2051: goto B2051;
      2057: goto B2057;
      2063: goto B2063;
      2069: goto B2069;
      2074: goto B2074;
    else D.Trap('invalid continuation') end;
  B2037:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ResultWord(4);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2047;
    D.Enter(8,D.Frame^);
    Exit;
  B2047:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(2074); goto B2074 end else begin D.Step(2051); goto B2051 end;
  B2051:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2057;
    D.Enter(8,D.Frame^);
    Exit;
  B2057:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := v2 and not (16);
    D.ResultWord(v3);
    PC := 2063;
    D.Enter(17,D.Frame^);
    Exit;
  B2063:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2069;
    D.Enter(7,D.Frame^);
    Exit;
  B2069:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    PC := 2074;
    D.Enter(16,D.Frame^);
    Exit;
  B2074:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2075, B2087, B2091, B2097, B2105, B2112;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2075: goto B2075;
      2087: goto B2087;
      2091: goto B2091;
      2097: goto B2097;
      2105: goto B2105;
      2112: goto B2112;
    else D.Trap('invalid continuation') end;
  B2075:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(4) + (v4));
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2087;
    D.Enter(8,D.Frame^);
    Exit;
  B2087:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(2112); goto B2112 end else begin D.Step(2091); goto B2091 end;
  B2091:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2097;
    D.Enter(8,D.Frame^);
    Exit;
  B2097:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(4) + (v2));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := D.Argument();
    v6 := v5 and not (v4);
    D.ResultWord(v6);
    PC := 2105;
    D.Enter(17,D.Frame^);
    Exit;
  B2105:
    v1 := D.Words[D.Global(19)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2112;
    D.IndirectCall();
    Exit;
  B2112:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2113, B2124, B2132, B2136, B2151;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2113: goto B2113;
      2124: goto B2124;
      2132: goto B2132;
      2136: goto B2136;
      2151: goto B2151;
    else D.Trap('invalid continuation') end;
  B2113:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.ExternalWord(D.Target(4),9);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2151); goto B2151 end else begin D.Step(2124); goto B2124 end;
  B2124:
    v1 := D.Words[D.Global(22)];
    v2 := Ord(v1 > 299);
    if v2=0 then begin D.Step(2136); goto B2136 end else begin D.Step(2132); goto B2132 end;
  B2132:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2136:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Global(21)];
    v5 := D.Words[D.Global(22)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+(v5))] := v6;
    v7 := D.Global(22);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(2151); goto B2151 end;
  B2151:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B2152, B2168, B2171, B2181, B2191, B2201, B2211, B2217, B2218, B2228, B2229, B2230;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2152: goto B2152;
      2168: goto B2168;
      2171: goto B2171;
      2181: goto B2181;
      2191: goto B2191;
      2201: goto B2201;
      2211: goto B2211;
      2217: goto B2217;
      2218: goto B2218;
      2228: goto B2228;
      2229: goto B2229;
      2230: goto B2230;
    else D.Trap('invalid continuation') end;
  B2152:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+77;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord((v5>=0) and (v5<=4));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(2229); goto B2229 end else begin D.Step(2168); goto B2168 end;
  B2168:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2171:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,25);
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2181;
    D.Enter(23,D.Frame^);
    Exit;
  B2181:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,27);
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2191;
    D.Enter(23,D.Frame^);
    Exit;
  B2191:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,26);
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2201;
    D.Enter(23,D.Frame^);
    Exit;
  B2201:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,28);
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2211;
    D.Enter(23,D.Frame^);
    Exit;
  B2211:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,29);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2217;
    D.Enter(24,D.Frame^);
    Exit;
  B2217:
    D.ReturnFrame();
    Exit;
  B2218:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,11);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 2228;
    D.Invoke(D.Target(1),5);
    Exit;
  B2228:
    D.ReturnFrame();
    Exit;
  B2229:
    v1 := D.Argument();
    begin D.Step(2230); goto B2230 end;
  B2230:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B2231, B2277, B2287, B2297, B2307, B2313, B2323, B2333;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      2231: goto B2231;
      2277: goto B2277;
      2287: goto B2287;
      2297: goto B2297;
      2307: goto B2307;
      2313: goto B2313;
      2323: goto B2323;
      2333: goto B2333;
    else D.Trap('invalid continuation') end;
  B2231:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(24)];
    v4 := D.Words[D.Global(25)];
    v5 := D.Check(Int64(v3)+Int64(v4)*3);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v9)+2)] := v10;
    v11 := D.Words[D.Global(22)];
    D.Words[D.Global(23)] := v11;
    v12 := D.Global(25);
    Inc(D.Words[D.Check(v12)],1);
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(18)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(19)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Token(0,25);
    v17 := D.Words[D.Global(12)];
    v18 := D.Words[D.Global(14)];
    v19 := D.Words[D.Global(16)];
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(v19);
    PC := 2277;
    D.Enter(23,D.Frame^);
    Exit;
  B2277:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,30);
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2287;
    D.Enter(23,D.Frame^);
    Exit;
  B2287:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,26);
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2297;
    D.Enter(23,D.Frame^);
    Exit;
  B2297:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,31);
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2307;
    D.Enter(23,D.Frame^);
    Exit;
  B2307:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,33);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2313;
    D.Enter(24,D.Frame^);
    Exit;
  B2313:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,25);
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2323;
    D.Enter(23,D.Frame^);
    Exit;
  B2323:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,32);
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2333;
    D.Enter(23,D.Frame^);
    Exit;
  B2333:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B2334, B2349, B2367, B2372, B2381, B2385, B2412, B2414;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2334: goto B2334;
      2349: goto B2349;
      2367: goto B2367;
      2372: goto B2372;
      2381: goto B2381;
      2385: goto B2385;
      2412: goto B2412;
      2414: goto B2414;
    else D.Trap('invalid continuation') end;
  B2334:
    D.Reserve(2);
    v1 := D.Words[D.Global(23)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(22)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(2381); goto B2381 end else begin D.Step(2349); goto B2349 end;
  B2349:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(21)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Global(20)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    v10 := D.Words[D.Global(21)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v10)+(v11))];
    D.ResultWord(v9);
    D.ResultWord(v12);
    PC := 2367;
    D.Enter(8,D.Frame^);
    Exit;
  B2367:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := v2 and not (1);
    D.ResultWord(v3);
    PC := 2372;
    D.Enter(17,D.Frame^);
    Exit;
  B2372:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2349); goto B2349 end else begin D.Step(2381); goto B2381 end;
  B2381:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2385;
    D.Enter(11,D.Frame^);
    Exit;
  B2385:
    v1 := D.Global(25);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(24)];
    v3 := D.Words[D.Global(25)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Global(22)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Global(23)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.Words[D.Global(18)] := v9;
    v10 := D.Words[D.Global(25)];
    v11 := Ord(v10=0);
    if v11=0 then begin D.Step(2414); goto B2414 end else begin D.Step(2412); goto B2412 end;
  B2412:
    PC := 2414;
    D.Enter(19,D.Frame^);
    Exit;
  B2414:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B2415, B2482, B2485;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      2415: goto B2415;
      2482: goto B2482;
      2485: goto B2485;
    else D.Trap('invalid continuation') end;
  B2415:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(6),2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) + (8));
    D.Words[D.Global(12)] := v8;
    v9 := D.ExternalWord(D.Target(6),2);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Cardinal(v10) shl (3 and 31));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v13) + (8));
    D.Words[D.Global(13)] := v14;
    v15 := D.ExternalWord(D.Target(6),2);
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Cardinal(v16) shl (3 and 31));
    v18 := LongInt(Int64(v15) + (v17));
    v19 := D.Words[D.Check(Int64(v18)+3)];
    D.Words[D.Global(14)] := v19;
    v20 := D.ExternalWord(D.Target(6),2);
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := LongInt(Cardinal(v21) shl (3 and 31));
    v23 := LongInt(Int64(v20) + (v22));
    v24 := D.Words[D.Check(Int64(v23)+4)];
    D.Words[D.Global(16)] := v24;
    v25 := D.ExternalWord(D.Target(6),2);
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := LongInt(Cardinal(v26) shl (3 and 31));
    v28 := LongInt(Int64(v25) + (v27));
    v29 := D.Words[D.Check(Int64(v28)+5)];
    D.Words[D.Global(15)] := v29;
    v30 := D.ExternalWord(D.Target(6),2);
    v31 := D.Words[D.Check(D.Frame^+4)];
    v32 := LongInt(Cardinal(v31) shl (3 and 31));
    v33 := LongInt(Int64(v30) + (v32));
    v34 := D.Words[D.Check(Int64(v33)+6)];
    D.Words[D.Global(17)] := v34;
    v35 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v35);
    PC := 2482;
    D.Enter(18,D.Frame^);
    Exit;
  B2482:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2485;
    D.Enter(11,D.Frame^);
    Exit;
  B2485:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2486, B2514, B2531;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2486: goto B2486;
      2514: goto B2514;
      2531: goto B2531;
    else D.Trap('invalid continuation') end;
  B2486:
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(11)] := 12;
    D.Words[D.Global(25)] := 0;
    D.Words[D.Global(22)] := 0;
    D.Words[D.Global(23)] := 0;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(26)] := 0;
    D.Words[D.Global(27)] := 31;
    begin D.Step(2514); goto B2514 end;
  B2514:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(26)];
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(26)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(26)] := v4;
    v5 := D.Words[D.Global(27)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2514); goto B2514 end else begin D.Step(2531); goto B2531 end;
  B2531:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    136..366: Routine14;
    369..369: Routine1;
    384..384: Routine2;
    398..398: Routine3;
    416..416: Routine4;
    436..436: Routine5;
    454..454: Routine6;
    473..473: Routine15;
    489..489: Routine7;
    504..504: Routine16;
    521..521: Routine8;
    536..536: Routine17;
    553..780: Routine18;
    783..875: Routine10;
    876..967: Routine19;
    968..979: Routine20;
    981..992: Routine21;
    994..1730: Routine22;
    1731..1754: Routine23;
    1755..1822: Routine24;
    1823..1842: Routine25;
    1843..1860: Routine26;
    1861..1922: Routine27;
    1923..1976: Routine28;
    1977..1993: Routine29;
    1994..2036: Routine30;
    2037..2074: Routine31;
    2075..2112: Routine32;
    2113..2151: Routine33;
    2152..2230: Routine11;
    2231..2333: Routine12;
    2334..2414: Routine13;
    2415..2485: Routine9;
    2486..2531: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
