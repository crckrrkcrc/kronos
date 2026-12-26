unit ExAot822_voc;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from abc/voc.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init822(var Image: TCodeModule);
procedure Run822(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init822(var Image: TCodeModule);
  const DataBytes: array[0..195] of Byte = (
    118,111,99,0,37,115,92,110,0,0,0,0,32,32,37,45,55,53,46,55,53,115,92,110,0,0,0,0,32,32,37,45,
    55,53,46,55,53,115,92,110,0,0,0,0,102,105,114,115,116,63,0,0,37,99,92,110,92,110,0,0,37,100,92,114,
    0,0,0,0,117,115,97,103,101,58,32,118,111,99,32,45,109,32,100,105,99,116,105,111,110,97,114,121,32,46,46,46,
    0,0,0,0,116,109,112,0,116,109,112,46,97,98,99,32,97,108,114,101,97,100,121,32,101,120,105,115,116,115,0,0,
    116,109,112,0,77,105,115,115,105,110,103,32,100,105,99,116,105,111,110,97,114,121,0,0,84,111,116,97,108,32,118,111,
    99,97,98,117,108,97,114,121,32,118,111,108,117,109,101,32,37,100,32,119,111,114,100,115,0,0,0,0,164,0,0,0,
    8,0,0,0);

  begin with Image do begin
    Name := 'voc'; Path := Name+'.pas';
    Pool := 47; Procs := 2; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 12; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 45;
    Imports[1].Target := 7;
    Imports[2].Target := 6;
    Imports[3].Target := 201;
  end end;

procedure Run822(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B8, B32, B34, B40, B44, B56, B70, B84, B96, B101, B107, B111, B113, B125, B134, B136, B139, B145, B160, B162;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      8: goto B8;
      32: goto B32;
      34: goto B34;
      40: goto B40;
      44: goto B44;
      56: goto B56;
      70: goto B70;
      84: goto B84;
      96: goto B96;
      101: goto B101;
      107: goto B107;
      111: goto B111;
      113: goto B113;
      125: goto B125;
      134: goto B134;
      136: goto B136;
      139: goto B139;
      145: goto B145;
      160: goto B160;
      162: goto B162;
    else D.Trap('invalid continuation') end;
  B8:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 63+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := 63+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+4)] := v8;
    D.CopyWords(v8,v6,v7);
    v9 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Words[D.Global(2)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 32;
    D.Invoke(D.Target(1),5);
    Exit;
  B32:
    v1 := D.Argument();
    if v1=0 then begin D.Step(134); goto B134 end else begin D.Step(34); goto B34 end;
  B34:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(44); goto B44 end else begin D.Step(40); goto B40 end;
  B40:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(136); goto B136 end;
  B44:
    v1 := D.Pool()+1;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 56;
    D.Invoke(D.Target(3),5);
    Exit;
  B56:
    D.Release(1);
    v1 := D.Pool()+3;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 70;
    D.Invoke(D.Target(3),5);
    Exit;
  B70:
    D.Release(1);
    v1 := D.Pool()+7;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 84;
    D.Invoke(D.Target(3),5);
    Exit;
  B84:
    D.Release(1);
    v1 := D.Pool()+11;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 96;
    D.Invoke(D.Target(3),5);
    Exit;
  B96:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 101;
    D.Invoke(D.Target(2),1);
    Exit;
  B101:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 121);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(111); goto B111 end end else begin D.Step(107); goto B107 end;
  B107:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 110);
    D.ResultWord(v2);
    begin D.Step(111); goto B111 end;
  B111:
    v1 := D.Argument();
    if v1=0 then begin D.Step(96); goto B96 end else begin D.Step(113); goto B113 end;
  B113:
    v1 := D.Pool()+13;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 125;
    D.Invoke(D.Target(3),5);
    Exit;
  B125:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 110);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(136); goto B136 end;
  B134:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(136); goto B136 end;
  B136:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(162); goto B162 end else begin D.Step(139); goto B139 end;
  B139:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 145;
    D.Invoke(D.Target(1),6);
    Exit;
  B145:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Pool()+15;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Global(4)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 160;
    D.Invoke(D.Target(3),5);
    Exit;
  B160:
    D.Release(1);
    begin D.Step(162); goto B162 end;
  B162:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B164, B175, B182, B183, B185, B196, B199, B208, B210, B215, B226, B230, B241, B252, B272, B275, B280, B291, B295, B302, B307, B316, B321, B334;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      164: goto B164;
      175: goto B175;
      182: goto B182;
      183: goto B183;
      185: goto B185;
      196: goto B196;
      199: goto B199;
      208: goto B208;
      210: goto B210;
      215: goto B215;
      226: goto B226;
      230: goto B230;
      241: goto B241;
      252: goto B252;
      272: goto B272;
      275: goto B275;
      280: goto B280;
      291: goto B291;
      295: goto B295;
      302: goto B302;
      307: goto B307;
      316: goto B316;
      321: goto B321;
      334: goto B334;
    else D.Trap('invalid continuation') end;
  B164:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(183); goto B183 end end else begin D.Step(175); goto B175 end;
  B175:
    D.ResultWord(45);
    D.ResultWord(109);
    PC := 182;
    D.Invoke(D.Target(4),3);
    Exit;
  B182:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(183); goto B183 end;
  B183:
    v1 := D.Argument();
    if v1=0 then begin D.Step(199); goto B199 end else begin D.Step(185); goto B185 end;
  B185:
    v1 := D.Pool()+17;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 196;
    D.Invoke(D.Target(3),5);
    Exit;
  B196:
    D.Finished^ := True;
    Exit;
  B199:
    v1 := D.Global(2);
    v2 := D.Pool()+25;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 208;
    D.Invoke(D.Target(1),1);
    Exit;
  B208:
    v1 := D.Argument();
    if v1=0 then begin D.Step(230); goto B230 end else begin D.Step(210); goto B210 end;
  B210:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 215;
    D.Invoke(D.Target(1),3);
    Exit;
  B215:
    v1 := D.Pool()+26;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 226;
    D.Invoke(D.Target(3),5);
    Exit;
  B226:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B230:
    D.Words[D.Global(4)] := 0;
    v1 := D.Global(2);
    v2 := D.Pool()+32;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 241;
    D.Invoke(D.Target(1),2);
    Exit;
  B241:
    D.Words[D.Global(5)] := 0;
    v1 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Global(6)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(316); goto B316 end else begin D.Step(252); goto B252 end;
  B252:
    v1 := D.Global(3);
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := D.Words[D.Global(5)];
    v4 := D.ExternalWord(D.Target(4),3);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v3));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v6)+1)];
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 272;
    D.Invoke(D.Target(1),1);
    Exit;
  B272:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(295); goto B295 end else begin D.Step(275); goto B275 end;
  B275:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 280;
    D.Invoke(D.Target(1),3);
    Exit;
  B280:
    v1 := D.Pool()+33;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 291;
    D.Invoke(D.Target(3),5);
    Exit;
  B291:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B295:
    v1 := D.Words[D.Global(3)];
    v2 := D.Token(0,1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 302;
    D.Invoke(D.Target(1),8);
    Exit;
  B302:
    v1 := D.Global(3);
    D.ResultWord(v1);
    PC := 307;
    D.Invoke(D.Target(1),3);
    Exit;
  B307:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(5)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(252); goto B252 end else begin D.Step(316); goto B316 end;
  B316:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 321;
    D.Invoke(D.Target(1),3);
    Exit;
  B321:
    v1 := D.Pool()+38;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 334;
    D.Invoke(D.Target(3),5);
    Exit;
  B334:
    D.Release(1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    8..162: Routine1;
    164..334: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
