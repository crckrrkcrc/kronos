unit ExAot768_genlib;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.1/genlib.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init768(var Image: TCodeModule);
procedure Run768(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init768(var Image: TCodeModule);
  const DataBytes: array[0..87] of Byte = (
    103,101,110,108,105,98,0,0,37,115,92,110,0,0,0,0,108,105,98,0,68,73,80,56,0,0,0,0,68,73,80,49,
    52,0,0,0,68,73,80,49,54,0,0,0,68,73,80,50,48,0,0,0,68,73,80,50,52,0,0,0,68,73,80,50,
    56,0,0,0,68,73,80,52,48,0,0,0,76,73,66,0,138,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'genlib'; Path := Name+'.pas';
    Pool := 20; Procs := 2; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 7; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 620;
    Imports[1].Target := 845;
    Imports[2].Target := 849;
  end end;

procedure Run768(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B8, B33, B42, B75, B92, B103, B119, B137;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      8: goto B8;
      33: goto B33;
      42: goto B42;
      75: goto B75;
      92: goto B92;
      103: goto B103;
      119: goto B119;
      137: goto B137;
    else D.Trap('invalid continuation') end;
  B8:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := 3+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+6)] := v6;
    D.CopyWords(v6,v4,v5);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v7 := D.Pool()+2;
    v8 := D.Reserve(0);
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v9);
    D.ResultWord(v7);
    D.ResultWord(4);
    D.ResultWord(v8);
    D.ResultWord(0);
    PC := 33;
    D.Invoke(D.Target(1),12);
    Exit;
  B33:
    D.Release(1);
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 42;
    D.Invoke(D.Target(3),5);
    Exit;
  B42:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := SarLongInt(v5,1 and 31);
    v7 := LongInt(Int64(v6) - (1));
    v8 := LongInt(Int64(v7) * (96));
    D.Words[D.Check(Int64(v4)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(96) * (v10));
    D.Words[D.Check(Int64(v9)+2)] := v11;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v12) - (1));
    D.Words[D.Check(D.Frame^+10)] := v13;
    v14 := Ord(v13 >= 0);
    if v14=0 then begin D.Step(137); goto B137 end else begin D.Step(75); goto B75 end;
  B75:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*5);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := SarLongInt(v6,1 and 31);
    v8 := Ord(v5 < v7);
    if v8=0 then begin D.Step(103); goto B103 end else begin D.Step(92); goto B92 end;
  B92:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) * (96));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    begin D.Step(119); goto B119 end;
  B103:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) - (1));
    v6 := LongInt(Int64(v5) * (96));
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(96) * (v8));
    D.Words[D.Check(Int64(v7)+1)] := v9;
    begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+2)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+3)] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+4)] := 4;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(75); goto B75 end else begin D.Step(137); goto B137 end;
  B137:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B138, B145, B159, B165, B172, B179, B186, B193, B200, B208;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      138: goto B138;
      145: goto B145;
      159: goto B159;
      165: goto B165;
      172: goto B172;
      179: goto B179;
      186: goto B186;
      193: goto B193;
      200: goto B200;
      208: goto B208;
    else D.Trap('invalid continuation') end;
  B138:
    D.Words[D.Global(2)] := 2147483520;
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 145;
    D.Invoke(D.Target(3),1);
    Exit;
  B145:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Pool()+4;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+5;
    D.ResultWord(v5);
    D.ResultWord(3);
    D.ResultWord(8);
    PC := 159;
    D.Enter(1,D.Frame^);
    Exit;
  B159:
    v1 := D.Pool()+7;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(14);
    PC := 165;
    D.Enter(1,D.Frame^);
    Exit;
  B165:
    v1 := D.Pool()+9;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(16);
    PC := 172;
    D.Enter(1,D.Frame^);
    Exit;
  B172:
    v1 := D.Pool()+11;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(20);
    PC := 179;
    D.Enter(1,D.Frame^);
    Exit;
  B179:
    v1 := D.Pool()+13;
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(24);
    PC := 186;
    D.Enter(1,D.Frame^);
    Exit;
  B186:
    v1 := D.Pool()+15;
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(28);
    PC := 193;
    D.Enter(1,D.Frame^);
    Exit;
  B193:
    v1 := D.Pool()+17;
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(40);
    PC := 200;
    D.Enter(1,D.Frame^);
    Exit;
  B200:
    v1 := D.Pool()+19;
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 208;
    D.Invoke(D.Target(3),9);
    Exit;
  B208:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    8..137: Routine1;
    138..208: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
