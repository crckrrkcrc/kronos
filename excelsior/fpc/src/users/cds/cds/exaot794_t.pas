unit ExAot794_t;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/t.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init794(var Image: TCodeModule);
procedure Run794(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init794(var Image: TCodeModule);
  const DataBytes: array[0..67] of Byte = (
    116,0,0,0,70,114,101,101,58,32,37,100,32,119,111,114,100,115,44,32,37,100,32,98,108,111,99,107,115,92,110,0,
    70,114,101,101,58,32,37,100,32,119,111,114,100,115,44,32,37,100,32,98,108,111,99,107,115,0,0,0,20,0,0,0,
    8,0,0,0);

  begin with Image do begin
    Name := 't'; Path := Name+'.pas';
    Pool := 15; Procs := 2; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 14; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 544;
    Imports[2].Target := 533;
    Imports[3].Target := 723;
    Imports[4].Target := 534;
  end end;

procedure Run794(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B8;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8: goto B8;
    else D.Trap('invalid continuation') end;
  B8:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Global(2);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Global(3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v4)],v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B20, B33, B48, B82, B87;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      20: goto B20;
      33: goto B33;
      48: goto B48;
      82: goto B82;
      87: goto B87;
    else D.Trap('invalid continuation') end;
  B20:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 0;
    v1 := D.Token(0,1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    PC := 33;
    D.Invoke(D.Target(4),14);
    Exit;
  B33:
    v1 := D.Pool()+1;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    v4 := D.Words[D.Global(2)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 48;
    D.Invoke(D.Target(5),5);
    Exit;
  B48:
    D.Release(2);
    v1 := D.Reserve(2);
    D.Words[D.Global(7)] := v1;
    v2 := D.Reserve(3);
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.Words[D.Check(Int64(v2)+1)] := 0;
    D.Words[D.Check(Int64(v2)+2)] := 1;
    v3 := D.Pool()+8;
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(25);
    D.SaveValues();
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 82;
    D.Invoke(D.Target(1),3);
    Exit;
  B82:
    D.Release(5);
    PC := 87;
    D.Invoke(D.Target(2),10);
    Exit;
  B87:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    8..8: Routine1;
    20..87: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
