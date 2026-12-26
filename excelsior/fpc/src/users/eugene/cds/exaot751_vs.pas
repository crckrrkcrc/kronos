unit ExAot751_vs;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/vs.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init751(var Image: TCodeModule);
procedure Run751(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init751(var Image: TCodeModule);
  const DataBytes: array[0..35] of Byte = (
    118,115,0,0,0,0,0,0,70,105,108,101,32,110,97,109,101,58,32,0,0,0,0,0,4,0,0,0,2,0,0,0,
    4,0,0,0);

  begin with Image do begin
    Name := 'vs'; Path := Name+'.pas';
    Pool := 6; Procs := 1; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 12; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 849;
    Imports[1].Target := 750;
    Imports[2].Target := 558;
    Imports[3].Target := 55;
    Imports[4].Target := 556;
    Imports[5].Target := 848;
    Imports[6].Target := 845;
  end end;

procedure Run751(var PC: Integer; const D: TDirectContext);
  procedure Routine0;
  label B4, B11, B19, B28, B36, B39, B44, B49, B58;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4: goto B4;
      11: goto B11;
      19: goto B19;
      28: goto B28;
      36: goto B36;
      39: goto B39;
      44: goto B44;
      49: goto B49;
      58: goto B58;
    else D.Trap('invalid continuation') end;
  B4:
    D.Words[D.Global(3)] := 2147483520;
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 11;
    D.Invoke(D.Target(1),1);
    Exit;
  B11:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+1;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(28); goto B28 end else begin D.Step(19); goto B19 end;
  B19:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 28;
    D.Invoke(D.Target(2),1);
    Exit;
  B28:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+5;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(39); goto B39 end else begin D.Step(36); goto B36 end;
  B36:
    D.Finished^ := True;
    Exit;
  B39:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 44;
    D.Invoke(D.Target(5),1);
    Exit;
  B44:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    D.ResultWord(v1);
    PC := 49;
    D.Invoke(D.Target(6),1);
    Exit;
  B49:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(6,1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 58;
    D.Invoke(D.Target(3),9);
    Exit;
  B58:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    4..58: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
