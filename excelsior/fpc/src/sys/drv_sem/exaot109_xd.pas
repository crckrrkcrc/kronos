unit ExAot109_XD;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv_sem/XD.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init109(var Image: TCodeModule);
procedure Run109(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init109(var Image: TCodeModule);
  const DataBytes: array[0..115] of Byte = (
    88,68,0,0,199,0,0,0,195,0,0,0,195,0,0,0,112,0,0,0,135,0,0,0,195,0,0,0,195,0,0,0,
    195,0,0,0,188,0,0,0,191,0,0,0,199,0,0,0,199,0,0,0,199,0,0,0,158,0,0,0,173,0,0,0,
    120,100,48,0,120,100,49,0,120,100,50,0,120,100,51,0,120,100,52,0,120,100,53,0,120,100,54,0,120,100,55,0,
    248,0,0,0,20,0,0,0,87,0,0,0,89,0,0,0,200,0,0,0);

  begin with Image do begin
    Name := 'XD'; Path := Name+'.pas';
    Pool := 24; Procs := 5; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 10; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 36;
    Imports[1].Target := 45;
    Imports[2].Target := 46;
    Imports[3].Target := 50;
    Imports[4].Target := 0;
    Imports[5].Target := 56;
    Imports[6].Target := 58;
  end end;

procedure Run109(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B20, B34, B39;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      20: goto B20;
      34: goto B34;
      39: goto B39;
    else D.Trap('invalid continuation') end;
  B20:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.BitTransfer(False);
    v5 := D.Argument();
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(39); goto B39 end else begin D.Step(34); goto B34 end;
  B34:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    D.ReturnFrame();
    Exit;
  B39:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 5;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+5)] := 9;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+6)] := 512;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := -(1);
    D.Words[D.Check(Int64(v10)+11)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := -(1);
    D.Words[D.Check(Int64(v12)+8)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := -(1);
    D.Words[D.Check(Int64(v14)+12)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := -(1);
    D.Words[D.Check(Int64(v16)+13)] := v17;
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := LongInt(Cardinal(v19) shl (3 and 31));
    D.Words[D.Check(Int64(v18)+4)] := v20;
    v21 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v21)+2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B87;
  var v1: LongInt;
  begin
    case PC of
      87: goto B87;
    else D.Trap('invalid continuation') end;
  B87:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B89, B108, B111, B112, B127, B135, B150, B158, B168, B173, B183, B188, B190, B191, B193, B194, B195, B199;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      89: goto B89;
      108: goto B108;
      111: goto B111;
      112: goto B112;
      127: goto B127;
      135: goto B135;
      150: goto B150;
      158: goto B158;
      168: goto B168;
      173: goto B173;
      183: goto B183;
      188: goto B188;
      190: goto B190;
      191: goto B191;
      193: goto B193;
      194: goto B194;
      195: goto B195;
      199: goto B199;
    else D.Trap('invalid continuation') end;
  B89:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+1;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord((v5>=0) and (v5<=14));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(194); goto B194 end else begin D.Step(108); goto B108 end;
  B108:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B111:
    D.ReturnFrame();
    Exit;
  B112:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Cardinal(v8) shl (9 and 31));
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.BitTransfer(False);
    v10 := D.Argument();
    v11 := Ord(v10=0);
    if v11=0 then begin D.Step(199); goto B199 end else begin D.Step(127); goto B127 end;
  B127:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := -2147483647;
    D.ReturnFrame();
    Exit;
  B135:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Cardinal(v8) shl (9 and 31));
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.BitTransfer(False);
    v10 := D.Argument();
    v11 := Ord(v10=0);
    if v11=0 then begin D.Step(199); goto B199 end else begin D.Step(150); goto B150 end;
  B150:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := -2147483647;
    D.ReturnFrame();
    Exit;
  B158:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(0);
    D.BitTransfer(False);
    v3 := D.Argument();
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(199); goto B199 end else begin D.Step(168); goto B168 end;
  B168:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    D.ReturnFrame();
    Exit;
  B173:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(0);
    D.BitTransfer(False);
    v3 := D.Argument();
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(199); goto B199 end else begin D.Step(183); goto B183 end;
  B183:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    D.ReturnFrame();
    Exit;
  B188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 190;
    D.Enter(1,D.Frame^);
    Exit;
  B190:
    D.ReturnFrame();
    Exit;
  B191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 193;
    D.Enter(2,D.Frame^);
    Exit;
  B193:
    D.ReturnFrame();
    Exit;
  B194:
    v1 := D.Argument();
    begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    begin D.Step(199); goto B199 end;
  B199:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B200, B227, B233, B235, B247;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      200: goto B200;
      227: goto B227;
      233: goto B233;
      235: goto B235;
      247: goto B247;
    else D.Trap('invalid continuation') end;
  B200:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.CopyWords(v7,v4,v6);
    v8 := D.Reserve(2);
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Token(0,3);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(64);
    D.ResultWord(v14);
    PC := 227;
    D.Invoke(D.Target(4),33);
    Exit;
  B227:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(235); goto B235 end else begin D.Step(233); goto B233 end;
  B233:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B235:
    v1 := D.ExternalWord(D.Target(5),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 247;
    D.Invoke(D.Target(5),4);
    Exit;
  B247:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B248, B254, B260, B266, B272, B278, B284, B290, B296, B299, B302, B307;
  var v1: LongInt;
  begin
    case PC of
      248: goto B248;
      254: goto B254;
      260: goto B260;
      266: goto B266;
      272: goto B272;
      278: goto B278;
      284: goto B284;
      290: goto B290;
      296: goto B296;
      299: goto B299;
      302: goto B302;
      307: goto B307;
    else D.Trap('invalid continuation') end;
  B248:
    v1 := D.Pool()+16;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(0);
    PC := 254;
    D.Enter(4,D.Frame^);
    Exit;
  B254:
    v1 := D.Pool()+17;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(1);
    PC := 260;
    D.Enter(4,D.Frame^);
    Exit;
  B260:
    v1 := D.Pool()+18;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2);
    PC := 266;
    D.Enter(4,D.Frame^);
    Exit;
  B266:
    v1 := D.Pool()+19;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 272;
    D.Enter(4,D.Frame^);
    Exit;
  B272:
    v1 := D.Pool()+20;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(4);
    PC := 278;
    D.Enter(4,D.Frame^);
    Exit;
  B278:
    v1 := D.Pool()+21;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(5);
    PC := 284;
    D.Enter(4,D.Frame^);
    Exit;
  B284:
    v1 := D.Pool()+22;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(6);
    PC := 290;
    D.Enter(4,D.Frame^);
    Exit;
  B290:
    v1 := D.Pool()+23;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(7);
    PC := 296;
    D.Enter(4,D.Frame^);
    Exit;
  B296:
    PC := 299;
    D.Invoke(D.Target(5),8);
    Exit;
  B299:
    PC := 302;
    D.Invoke(D.Target(3),1);
    Exit;
  B302:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 307;
    D.Invoke(D.Target(3),9);
    Exit;
  B307:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    20..39: Routine1;
    87..87: Routine2;
    89..199: Routine3;
    200..247: Routine4;
    248..307: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
