unit ExAot248_cdsHeap;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped/cdsHeap.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init248(var Image: TCodeModule);
procedure Run248(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init248(var Image: TCodeModule);
  const DataBytes: array[0..119] of Byte = (
    99,100,115,72,101,97,112,0,240,197,210,197,208,207,204,206,197,206,193,32,196,201,206,193,205,201,222,197,211,203,193,209,
    32,208,193,205,209,212,216,44,32,207,222,197,206,216,32,214,193,204,216,46,46,46,0,0,99,100,115,72,101,97,112,58,
    32,37,37,115,0,0,0,0,99,100,115,72,101,97,112,58,32,37,37,115,0,0,0,0,99,100,115,72,101,97,112,58,
    32,37,37,115,0,0,0,0,192,0,0,0,16,0,0,0,82,0,0,0,127,0,0,0);

  begin with Image do begin
    Name := 'cdsHeap'; Path := Name+'.pas';
    Pool := 26; Procs := 4; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 8; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 38;
    Imports[1].Target := 0;
    Imports[2].Target := 245;
    Imports[3].Target := 37;
    Imports[4].Target := 56;
  end end;

procedure Run248(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B16, B25, B30, B31, B39, B51, B52, B75, B81;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      16: goto B16;
      25: goto B25;
      30: goto B30;
      31: goto B31;
      39: goto B39;
      51: goto B51;
      52: goto B52;
      75: goto B75;
      81: goto B81;
    else D.Trap('invalid continuation') end;
  B16:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 25;
    D.Invoke(D.Target(2),4);
    Exit;
  B25:
    v1 := D.ExternalWord(D.Target(2),2);
    if v1=0 then begin D.Step(31); goto B31 end else begin D.Step(30); goto B30 end;
  B30:
    D.ReturnFrame();
    Exit;
  B31:
    v1 := D.ExternalWord(D.Target(2),3);
    v2 := Ord(v1 = 128);
    if v2=0 then begin D.Step(52); goto B52 end else begin D.Step(39); goto B39 end;
  B39:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Pool()+2;
    D.ForwardWords(v1,v2,12);
    D.ResultWord(3);
    PC := 51;
    D.Invoke(D.Target(3),4);
    Exit;
  B51:
    D.ReturnFrame();
    Exit;
  B52:
    v1 := D.Reserve(2);
    v2 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 80;
    v3 := D.ExternalWord(D.Target(2),3);
    v4 := D.Pool()+14;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 75;
    D.Invoke(D.Target(5),6);
    Exit;
  B75:
    D.Release(2);
    D.ResultWord(2);
    PC := 81;
    D.Invoke(D.Target(3),4);
    Exit;
  B81:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B82, B91, B96, B97, B120, B126;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      82: goto B82;
      91: goto B91;
      96: goto B96;
      97: goto B97;
      120: goto B120;
      126: goto B126;
    else D.Trap('invalid continuation') end;
  B82:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 91;
    D.Invoke(D.Target(2),5);
    Exit;
  B91:
    v1 := D.ExternalWord(D.Target(2),2);
    if v1=0 then begin D.Step(97); goto B97 end else begin D.Step(96); goto B96 end;
  B96:
    D.ReturnFrame();
    Exit;
  B97:
    v1 := D.Reserve(2);
    v2 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 80;
    v3 := D.ExternalWord(D.Target(2),3);
    v4 := D.Pool()+18;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 120;
    D.Invoke(D.Target(5),6);
    Exit;
  B120:
    D.Release(2);
    D.ResultWord(2);
    PC := 126;
    D.Invoke(D.Target(3),4);
    Exit;
  B126:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B127, B135, B140, B141, B149, B161, B162, B185, B191;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      127: goto B127;
      135: goto B135;
      140: goto B140;
      141: goto B141;
      149: goto B149;
      161: goto B161;
      162: goto B162;
      185: goto B185;
      191: goto B191;
    else D.Trap('invalid continuation') end;
  B127:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 135;
    D.Invoke(D.Target(2),6);
    Exit;
  B135:
    v1 := D.ExternalWord(D.Target(2),2);
    if v1=0 then begin D.Step(141); goto B141 end else begin D.Step(140); goto B140 end;
  B140:
    D.ReturnFrame();
    Exit;
  B141:
    v1 := D.ExternalWord(D.Target(2),3);
    v2 := Ord(v1 = 128);
    if v2=0 then begin D.Step(162); goto B162 end else begin D.Step(149); goto B149 end;
  B149:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Pool()+2;
    D.ForwardWords(v1,v2,12);
    D.ResultWord(3);
    PC := 161;
    D.Invoke(D.Target(3),4);
    Exit;
  B161:
    D.ReturnFrame();
    Exit;
  B162:
    v1 := D.Reserve(2);
    v2 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 80;
    v3 := D.ExternalWord(D.Target(2),3);
    v4 := D.Pool()+22;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 185;
    D.Invoke(D.Target(5),6);
    Exit;
  B185:
    D.Release(2);
    D.ResultWord(2);
    PC := 191;
    D.Invoke(D.Target(3),4);
    Exit;
  B191:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B192;
  begin
    case PC of
      192: goto B192;
    else D.Trap('invalid continuation') end;
  B192:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    16..81: Routine1;
    82..126: Routine2;
    127..191: Routine3;
    192..192: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
