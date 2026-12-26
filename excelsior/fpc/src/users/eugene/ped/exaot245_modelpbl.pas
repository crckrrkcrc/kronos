unit ExAot245_ModelPbl;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped/ModelPbl.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init245(var Image: TCodeModule);
procedure Run245(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init245(var Image: TCodeModule);
  const DataBytes: array[0..59] of Byte = (
    77,111,100,101,108,80,98,108,0,0,0,0,67,82,65,83,72,0,0,0,245,0,0,0,24,0,0,0,196,0,0,0,
    183,0,0,0,221,0,0,0,85,0,0,0,6,0,0,0,100,0,0,0,2,0,0,0,21,0,0,0);

  begin with Image do begin
    Name := 'ModelPbl'; Path := Name+'.pas';
    Pool := 5; Procs := 6; Code := Procs;
    Multi := 2; Extra := 121;
    Globals := 11; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 0;
  end end;

procedure Run245(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B24, B40, B76;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      24: goto B24;
      40: goto B40;
      76: goto B76;
    else D.Trap('invalid continuation') end;
  B24:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+3)];
    v4 := v3 and not (3);
    D.Mask^ := v4;
    PC := 40;
    D.Invoke(D.Target(1),1);
    Exit;
  B40:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+17)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Global(0);
    v9 := LongInt(Int64(0) + (v8));
    D.Words[D.Check(Int64(v7)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Check(D.Frame^+0);
    v12 := LongInt(Int64(0) + (v11));
    D.Words[D.Check(Int64(v10)+2)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Mask^;
    D.Words[D.Check(Int64(v13)+4)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := LongInt(Int64(v15) + (5));
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+2)];
    D.ForwardWords(v16,v18,6);
    v19 := D.Words[D.Global(3)];
    D.ResultWord(0);
    D.ResultWord(v19);
    D.ResultWord(v19);
    PC := 76;
    D.TransferProcess();
    Exit;
  B76:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B85, B91, B102, B103, B165, B170, B177, B181;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38: LongInt;
  begin
    case PC of
      85: goto B85;
      91: goto B91;
      102: goto B102;
      103: goto B103;
      165: goto B165;
      170: goto B170;
      177: goto B177;
      181: goto B181;
    else D.Trap('invalid continuation') end;
  B85:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(91); goto B91 end;
  B91:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(103); goto B103 end else begin D.Step(102); goto B102 end;
  B102:
    D.ReturnFrame();
    Exit;
  B103:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+17)] := v5;
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    D.Words[D.Check(Int64(v10)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    D.Words[D.Check(Int64(v13)+2)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    D.Words[D.Check(Int64(v16)+3)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(Int64(v20)+2)];
    v22 := LongInt(Int64(v21) + (6));
    D.Words[D.Check(Int64(v19)+4)] := v22;
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := LongInt(Int64(v25) + (5));
    D.ForwardWords(v24,v26,6);
    v27 := D.Words[D.Check(D.Frame^+5)];
    v28 := D.Words[D.Check(Int64(v27)+4)];
    v29 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v28)+0)] := v29;
    v30 := D.Words[D.Check(D.Frame^+5)];
    v31 := LongInt(Int64(v30) + (4));
    Inc(D.Words[D.Check(v31)],1);
    v32 := D.Words[D.Check(D.Frame^+5)];
    v33 := D.Words[D.Check(Int64(v32)+4)];
    D.Words[D.Check(Int64(v33)+0)] := 1;
    v34 := D.Words[D.Check(D.Frame^+5)];
    v35 := LongInt(Int64(v34) + (4));
    Inc(D.Words[D.Check(v35)],1);
    v36 := D.Words[D.Global(7)];
    v37 := D.Words[D.Check(D.Frame^+5)];
    v38 := Ord(v36 <> v37);
    if v38=0 then begin D.Step(177); goto B177 end else begin D.Step(165); goto B165 end;
  B165:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 170;
    D.Invoke(D.Target(1),3);
    Exit;
  B170:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v3);
    PC := 177;
    D.Invoke(D.Target(1),2);
    Exit;
  B177:
    v1 := D.Global(7);
    D.ResultWord(v1);
    D.ResultWord(v1);
    PC := 181;
    D.TransferProcess();
    Exit;
  B181:
    begin D.Step(91); goto B91 end;
  end;
  procedure Routine3;
  label B183, B195;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      183: goto B183;
      195: goto B195;
    else D.Trap('invalid continuation') end;
  B183:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(4)] := v4;
    v5 := D.Global(7);
    D.ResultWord(v5);
    D.ResultWord(v5);
    PC := 195;
    D.TransferProcess();
    Exit;
  B195:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B196, B204, B212, B215;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      196: goto B196;
      204: goto B204;
      212: goto B212;
      215: goto B215;
    else D.Trap('invalid continuation') end;
  B196:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    PC := 204;
    D.Invoke(D.Target(1),1);
    Exit;
  B204:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(215); goto B215 end else begin D.Step(212); goto B212 end;
  B212:
    D.Trap('TRAP 72');
    Exit;
  B215:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+17)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B221, B229, B237, B241, B244;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      221: goto B221;
      229: goto B229;
      237: goto B237;
      241: goto B241;
      244: goto B244;
    else D.Trap('invalid continuation') end;
  B221:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    PC := 229;
    D.Invoke(D.Target(1),1);
    Exit;
  B229:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(241); goto B241 end else begin D.Step(237); goto B237 end;
  B237:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B241:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 244;
    D.Enter(3,D.Frame^);
    Exit;
  B244:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B245, B264;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      245: goto B245;
      264: goto B264;
    else D.Trap('invalid continuation') end;
  B245:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(3)] := 0;
    v1 := D.Token(0,5);
    v2 := D.Words[D.Global(6)];
    v3 := D.Global(7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(100);
    D.ResultWord(v3);
    PC := 264;
    D.Invoke(D.Target(1),24);
    Exit;
  B264:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+3;
    D.ForwardWords(v1,v2,2);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    24..76: Routine1;
    85..181: Routine5;
    183..195: Routine3;
    196..215: Routine2;
    221..244: Routine4;
    245..264: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
