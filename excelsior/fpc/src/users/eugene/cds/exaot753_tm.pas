unit ExAot753_tm;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/tm.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init753(var Image: TCodeModule);
procedure Run753(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init753(var Image: TCodeModule);
  const DataBytes: array[0..51] of Byte = (
    116,109,0,0,116,109,32,60,109,111,100,101,108,32,110,97,109,101,62,92,110,0,0,0,37,115,92,110,0,0,0,0,
    4,0,0,0,3,0,0,0,4,0,0,0,2,0,0,0,11,0,0,0);

  begin with Image do begin
    Name := 'tm'; Path := Name+'.pas';
    Pool := 8; Procs := 1; Code := Procs;
    Multi := 2; Extra := 15;
    Globals := 14; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 752;
    Imports[1].Target := 851;
    Imports[2].Target := 850;
    Imports[3].Target := 558;
    Imports[4].Target := 55;
    Imports[5].Target := 556;
    Imports[6].Target := 845;
    Imports[7].Target := 847;
  end end;

procedure Run753(var PC: Integer; const D: TDirectContext);
  procedure Routine0;
  label B4, B9, B14, B20, B25, B27, B38, B41, B45, B47, B61, B66, B71, B76, B80;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4: goto B4;
      9: goto B9;
      14: goto B14;
      20: goto B20;
      25: goto B25;
      27: goto B27;
      38: goto B38;
      41: goto B41;
      45: goto B45;
      47: goto B47;
      61: goto B61;
      66: goto B66;
      71: goto B71;
      76: goto B76;
      80: goto B80;
    else D.Trap('invalid continuation') end;
  B4:
    D.Words[D.Global(4)] := 2147483520;
    PC := 9;
    D.Invoke(D.Target(2),3);
    Exit;
  B9:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 14;
    D.Invoke(D.Target(2),1);
    Exit;
  B14:
    v1 := D.Words[D.Global(3)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(25); goto B25 end end else begin D.Step(20); goto B20 end;
  B20:
    D.ResultWord(104);
    PC := 25;
    D.Invoke(D.Target(2),4);
    Exit;
  B25:
    v1 := D.Argument();
    if v1=0 then begin D.Step(41); goto B41 end else begin D.Step(27); goto B27 end;
  B27:
    v1 := D.Pool()+1;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 38;
    D.Invoke(D.Target(1),1);
    Exit;
  B38:
    D.Finished^ := True;
    Exit;
  B41:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 45;
    D.Invoke(D.Target(6),1);
    Exit;
  B45:
    v1 := D.Argument();
    if v1=0 then begin D.Step(66); goto B66 end else begin D.Step(47); goto B47 end;
  B47:
    v1 := D.Pool()+6;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(6),2);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 61;
    D.Invoke(D.Target(1),1);
    Exit;
  B61:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B66:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 71;
    D.Invoke(D.Target(5),1);
    Exit;
  B71:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    D.ResultWord(v1);
    PC := 76;
    D.Invoke(D.Target(8),1);
    Exit;
  B76:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 80;
    D.Invoke(D.Target(8),2);
    Exit;
  B80:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    4..80: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
