unit ExAot120_PRwsIO;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drvws/PRwsIO.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init120(var Image: TCodeModule);
procedure Run120(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init120(var Image: TCodeModule);
  const DataBytes: array[0..63] of Byte = (
    80,82,119,115,73,79,0,0,84,0,0,0,124,0,0,0,124,0,0,0,124,0,0,0,71,0,0,0,112,114,48,0,
    0,0,0,0,222,0,0,0,20,0,0,0,41,0,0,0,129,0,0,0,137,0,0,0,2,0,0,0,2,0,0,0);

  begin with Image do begin
    Name := 'PRwsIO'; Path := Name+'.pas';
    Pool := 9; Procs := 5; Code := Procs;
    Multi := 1; Extra := 2;
    Globals := 13; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 46;
    Imports[1].Target := 58;
    Imports[2].Target := 50;
    Imports[3].Target := 0;
    Imports[4].Target := 56;
  end end;

procedure Run120(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B20, B23, B32, B37;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      20: goto B20;
      23: goto B23;
      32: goto B32;
      37: goto B37;
    else D.Trap('invalid continuation') end;
  B20:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(23); goto B23 end;
  B23:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord((Cardinal(4)<32) and Odd(Cardinal(v3) shr (4 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(23); goto B23 end else begin D.Step(32); goto B32 end;
  B32:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    if v2=0 then begin D.Step(23); goto B23 end else begin D.Step(37); goto B37 end;
  B37:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B41, B68, B71, B84, B100, B105, B111, B123, B124, B128;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      41: goto B41;
      68: goto B68;
      71: goto B71;
      84: goto B84;
      100: goto B100;
      105: goto B105;
      111: goto B111;
      123: goto B123;
      124: goto B124;
      128: goto B128;
    else D.Trap('invalid continuation') end;
  B41:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := v6 and (255);
    v8 := LongInt(Int64(v7) - (4));
    v9 := Ord((v8>=0) and (v8<=4));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(123); goto B123 end else begin D.Step(68); goto B68 end;
  B68:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B71:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+6)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    D.ReturnFrame();
    Exit;
  B84:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+6)] := 0;
    begin D.Step(100); goto B100 end;
  B100:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(128); goto B128 end else begin D.Step(105); goto B105 end;
  B105:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v4);
    PC := 111;
    D.Enter(1,D.Frame^);
    Exit;
  B111:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (6));
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(100); goto B100 end;
  B123:
    v1 := D.Argument();
    begin D.Step(124); goto B124 end;
  B124:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    begin D.Step(128); goto B128 end;
  B128:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B129, B134;
  var v1, v2: LongInt;
  begin
    case PC of
      129: goto B129;
      134: goto B134;
    else D.Trap('invalid continuation') end;
  B129:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 134;
    D.Invoke(D.Target(3),34);
    Exit;
  B134:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B137, B179, B199, B205, B209, B221;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      137: goto B137;
      179: goto B179;
      199: goto B199;
      205: goto B205;
      209: goto B209;
      221: goto B221;
    else D.Trap('invalid continuation') end;
  B137:
    D.Reserve(1);
    D.Words[D.Global(3)] := 8519928;
    D.Words[D.Global(4)] := 8519929;
    D.Words[D.Global(5)] := 8519930;
    D.Words[D.Global(6)] := 8519931;
    D.Words[D.Check(Int64(8519931)+0)] := 174;
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+7;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Token(0,3);
    D.ResultWord(v4);
    PC := 179;
    D.Invoke(D.Target(5),6);
    Exit;
  B179:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v3 := D.Pool()+8;
    v4 := D.Token(0,2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(128);
    D.ResultWord(v4);
    PC := 199;
    D.Invoke(D.Target(3),33);
    Exit;
  B199:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(209); goto B209 end else begin D.Step(205); goto B205 end;
  B205:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B209:
    v1 := D.ExternalWord(D.Target(5),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Global(2)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(1);
    PC := 221;
    D.Invoke(D.Target(5),4);
    Exit;
  B221:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B222, B231, B234, B237, B242;
  var v1: LongInt;
  begin
    case PC of
      222: goto B222;
      231: goto B231;
      234: goto B234;
      237: goto B237;
      242: goto B242;
    else D.Trap('invalid continuation') end;
  B222:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    PC := 231;
    D.Enter(4,D.Frame^);
    Exit;
  B231:
    PC := 234;
    D.Invoke(D.Target(5),8);
    Exit;
  B234:
    PC := 237;
    D.Invoke(D.Target(2),1);
    Exit;
  B237:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 242;
    D.Invoke(D.Target(2),9);
    Exit;
  B242:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    20..37: Routine1;
    41..128: Routine2;
    129..134: Routine3;
    137..221: Routine4;
    222..242: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
