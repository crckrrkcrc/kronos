unit ExAot493_fcHeap;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from f77.2/fcHeap.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init493(var Image: TCodeModule);
procedure Run493(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init493(var Image: TCodeModule);
  const DataBytes: array[0..59] of Byte = (
    102,99,72,101,97,112,0,0,83,0,0,0,28,0,0,0,55,0,0,0,63,0,0,0,77,0,0,0,80,0,0,0,
    72,0,0,0,7,0,0,0,16,39,0,0,3,0,0,0,9,0,0,0,2,0,0,0,9,0,0,0);

  begin with Image do begin
    Name := 'fcHeap'; Path := Name+'.pas';
    Pool := 2; Procs := 7; Code := Procs;
    Multi := 3; Extra := 10018;
    Globals := 17; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 36;
    Imports[1].Target := 41;
    Imports[2].Target := 498;
    Imports[3].Target := 495;
    Imports[4].Target := 718;
  end end;

procedure Run493(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B28, B50, B54;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      28: goto B28;
      50: goto B50;
      54: goto B54;
    else D.Trap('invalid continuation') end;
  B28:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Global(8)];
    if (v5<0) or (v5>9999) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(Int64(v3)+0)] := v6;
    v7 := D.Global(8);
    v8 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v7)],v8);
    v9 := D.Words[D.Global(8)];
    v10 := D.Words[D.Global(9)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(54); goto B54 end else begin D.Step(50); goto B50 end;
  B50:
    D.ResultWord(13);
    PC := 54;
    D.Invoke(D.Target(1),8);
    Exit;
  B54:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B55;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      55: goto B55;
    else D.Trap('invalid continuation') end;
  B55:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B63;
  begin
    case PC of
      63: goto B63;
    else D.Trap('invalid continuation') end;
  B63:
    D.Reserve(1);
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(9)] := 9999;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B72;
  begin
    case PC of
      72: goto B72;
    else D.Trap('invalid continuation') end;
  B72:
    D.Reserve(1);
    D.Words[D.Global(8)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B77;
  var v1: LongInt;
  begin
    case PC of
      77: goto B77;
    else D.Trap('invalid continuation') end;
  B77:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Global(10)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B80;
  var v1: LongInt;
  begin
    case PC of
      80: goto B80;
    else D.Trap('invalid continuation') end;
  B80:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Global(8)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B83;
  begin
    case PC of
      83: goto B83;
    else D.Trap('invalid continuation') end;
  B83:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    28..54: Routine1;
    55..55: Routine2;
    63..63: Routine3;
    72..72: Routine6;
    77..77: Routine4;
    80..80: Routine5;
    83..83: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
