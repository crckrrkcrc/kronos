unit ExAot239_InOut;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from pc_test/InOut.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init239(var Image: TCodeModule);
procedure Run239(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init239(var Image: TCodeModule);
  const DataBytes: array[0..51] of Byte = (
    73,110,79,117,116,0,0,0,37,45,42,115,0,0,0,0,37,42,100,0,37,42,46,42,102,0,0,0,92,110,0,0,
    98,0,0,0,20,0,0,0,42,0,0,0,63,0,0,0,87,0,0,0);

  begin with Image do begin
    Name := 'InOut'; Path := Name+'.pas';
    Pool := 8; Procs := 5; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 5; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 36;
    Imports[1].Target := 41;
  end end;

procedure Run239(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B20, B39;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      20: goto B20;
      39: goto B39;
    else D.Trap('invalid continuation') end;
  B20:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+2;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v7);
    D.ResultWord(v4);
    D.ResultWord(4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 39;
    D.Invoke(D.Target(1),12);
    Exit;
  B39:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B42, B60;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      42: goto B42;
      60: goto B60;
    else D.Trap('invalid continuation') end;
  B42:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+4;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v6);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 60;
    D.Invoke(D.Target(1),12);
    Exit;
  B60:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B63, B84;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      63: goto B63;
      84: goto B84;
    else D.Trap('invalid continuation') end;
  B63:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+5;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v8);
    D.ResultWord(v4);
    D.ResultWord(5);
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 84;
    D.Invoke(D.Target(1),12);
    Exit;
  B84:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B87, B97;
  var v1, v2: LongInt;
  begin
    case PC of
      87: goto B87;
      97: goto B97;
    else D.Trap('invalid continuation') end;
  B87:
    v1 := D.Pool()+7;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 97;
    D.Invoke(D.Target(1),12);
    Exit;
  B97:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B98;
  begin
    case PC of
      98: goto B98;
    else D.Trap('invalid continuation') end;
  B98:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    20..39: Routine1;
    42..60: Routine2;
    63..84: Routine3;
    87..97: Routine4;
    98..98: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
