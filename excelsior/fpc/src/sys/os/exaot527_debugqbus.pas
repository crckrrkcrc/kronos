unit ExAot527_deBugQbus;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from os/deBugQbus.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init527(var Image: TCodeModule);
procedure Run527(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init527(var Image: TCodeModule);
  const DataBytes: array[0..19] of Byte = (
    100,101,66,117,103,0,0,0,109,0,0,0,89,0,0,0,12,0,0,0);

  begin with Image do begin
    Name := 'deBug'; Path := Name+'.pas';
    Pool := 2; Procs := 3; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 5; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 33;
    Imports[1].Target := 55;
  end end;

procedure Run527(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B12, B21, B26, B31, B37, B46, B52, B59, B64, B73, B78, B86;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      12: goto B12;
      21: goto B21;
      26: goto B26;
      31: goto B31;
      37: goto B37;
      46: goto B46;
      52: goto B52;
      59: goto B59;
      64: goto B64;
      73: goto B73;
      78: goto B78;
      86: goto B86;
    else D.Trap('invalid continuation') end;
  B12:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(21); goto B21 end;
  B21:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(86); goto B86 end else begin D.Step(26); goto B26 end;
  B26:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(86); goto B86 end else begin D.Step(31); goto B31 end;
  B31:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    begin D.Step(37); goto B37 end;
  B37:
    v1 := D.Ports[Word(32698)];
    v2 := v1 and (128);
    if v2=0 then begin D.Step(37); goto B37 end else begin D.Step(46); goto B46 end;
  B46:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 30);
    if v2=0 then begin D.Step(59); goto B59 end else begin D.Step(52); goto B52 end;
  B52:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Ports[Word(32699)] := v1;
    begin D.Step(78); goto B78 end;
  B59:
    D.Ports[Word(32699)] := 13;
    begin D.Step(64); goto B64 end;
  B64:
    v1 := D.Ports[Word(32698)];
    v2 := v1 and (128);
    if v2=0 then begin D.Step(64); goto B64 end else begin D.Step(73); goto B73 end;
  B73:
    D.Ports[Word(32699)] := 10;
    begin D.Step(78); goto B78 end;
  B78:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(21); goto B21 end;
  B86:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B89, B106;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      89: goto B89;
      106: goto B106;
    else D.Trap('invalid continuation') end;
  B89:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Store(0);
    v5 := D.Token(0,2);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 106;
    D.Invoke(D.Target(2),1);
    Exit;
  B106:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B109;
  begin
    case PC of
      109: goto B109;
    else D.Trap('invalid continuation') end;
  B109:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    12..86: Routine2;
    89..106: Routine1;
    109..109: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
