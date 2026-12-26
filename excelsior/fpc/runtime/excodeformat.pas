unit ExCodeFormat;
{$mode objfpc}{$H+}{$B-}
interface
uses SysUtils, ExCodeTypes;

type ECodeFormat = class(Exception);
function WordAt(const Data: TBytes; Index: Integer): Cardinal;
procedure Decode(var M: TCodeModule; loaderMessage: Boolean = False; Embedded: Boolean = False);
type TCodeModules = array of TCodeModule;
procedure DecodeLinked(var Root: TCodeModule; out Members: TCodeModules);
const MaxGraphBytes = 32*1024*1024;
implementation
uses ExDefCode;

function WordAt(const Data: TBytes; Index: Integer): Cardinal;
begin
  Result := LEtoN(PCardinal(@Data[Index*4])^);
end;

{ defCode.d offsets and lengths are in 32-bit words. Procedure entries
  are byte offsets relative to the start of the procedure table. }
procedure Decode(var M: TCodeModule; loaderMessage: Boolean; Embedded: Boolean);
var P,I,Limit,Ext,Offset,Size: Integer;
    Internal: string;

  procedure Invalid(const Detail: string);
  begin
    raise ECodeFormat.Create(M.Path+': invalid .cod '+Detail);
  end;

  function Count(Index: Integer): Integer;
  var V: Cardinal;
  begin
    V := WordAt(M.Data,Index);
    if V > MaxGraphBytes div 4 then Invalid('size');
    Result := V;
  end;

  function ReadName(Last: Integer): string;
  var Start: Integer;
  begin
    Start := P;
    while (P < Last) and (M.Data[P] <> 0) do
    begin
      if (M.Data[P] < 33) or (M.Data[P] = 47) or (P-Start >= 255) then Invalid('name');
      Inc(P);
    end;
    if (P >= Last) or (P = Start) then Invalid('name');
    SetString(Result,PAnsiChar(@M.Data[Start]),P-Start);
    P := (P+4) and not 3;
  end;

begin
  Limit := Length(M.Data) div 4;
  if (Limit < K_info_size) or (Length(M.Data) mod 4 <> 0) then Invalid('header');
  M.Extra := 0;
  M.Flags := WordAt(M.Data,0);
  if (M.Flags and K_vers_mask <> K_cur_vers) or ((M.Flags and K_cpu_mask) shr 24 > 2) then Invalid('version or CPU');
  M.Stamp := WordAt(M.Data,1);
  Count(5);
  Count(6);
  M.Pool := Count(3);
  M.Code := Count(4);
  M.Globals := Count(7);
  Ext := Count(8);
  M.Procs := Count(9);
  M.Multi := Count(10);
  M.Tag := WordAt(M.Data,13);
  P := K_info_size+M.Pool+M.Code+2*M.Multi;
  if (Ext < 1) or (Ext > 256) or (M.Globals < Ext+2) or
     (M.Procs < 1) or (M.Procs >= M.Code) or (P > Limit) then Invalid('layout');
  P := SizeOf(T_code_rec);
  Internal := ReadName(SizeOf(T_code_rec)+4*M.Pool);
  if Embedded then M.Name := Internal;
  if M.Name <> Internal then begin
    if loaderMessage then raise ECodeFormat.Create('"'+M.Name+'"#"'+Internal+'"');
    Invalid('name '+Internal+' expected '+M.Name);
  end;
  P := K_info_size+M.Pool;
  for I := 0 to M.Procs-1 do
  begin
    Offset := Count(P+I);
    if (Offset < M.Procs*4) or (Offset >= M.Code*4) then Invalid('entry');
  end;
  Inc(P,M.Code);
  for I := 1 to M.Multi do
  begin
    Offset := Count(P);
    Size := Count(P+1);
    if (Offset < 2) or (Offset >= M.Globals-Ext) or
       (Size > MaxGraphBytes div 4-M.Extra) then Invalid('multiglobal');
    Inc(M.Extra,Size);
    Inc(P,2);
  end;
  P := P*4;
  SetLength(M.Imports,Ext-1);
  for I := 0 to Ext-2 do
  begin
    if P+4 >= Length(M.Data) then Invalid('import');
    M.Imports[I].Stamp := WordAt(M.Data,P div 4);
    Inc(P,4);
    M.Imports[I].Name := ReadName(Length(M.Data));
  end;
  if P <> Length(M.Data) then Invalid('trailing data');
end;

{$I exlinkedcode.inc}
end.
