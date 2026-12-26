unit ExAot572_vePbl;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/vePbl.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init572(var Image: TCodeModule);
procedure Run572(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init572(var Image: TCodeModule);
  const DataBytes: array[0..11] of Byte = (
    118,101,80,98,108,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'vePbl'; Path := Name+'.pas';
    Pool := 2; Procs := 1; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 15; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 556;
  end end;

procedure Run572(var PC: Integer; const D: TDirectContext);
  procedure Routine0;
  label B4;
  begin
    case PC of
      4: goto B4;
    else D.Trap('invalid continuation') end;
  B4:
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(7)] := 8;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    4..4: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
