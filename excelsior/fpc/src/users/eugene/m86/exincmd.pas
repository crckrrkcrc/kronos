unit ExInCmd;
{$mode objfpc}{$H+}
interface

{$I incmd_api.inc}

type
  TCodeBuffer = class
  private
    procedure Reserve(N,Extra: Integer);
  public
    Code: array of Byte;
    Cnt: Integer;
    procedure B(N: Integer);
    procedure W(N: Integer);
    function New_Code(N: Integer): Integer;
  end;

implementation
uses SysUtils;

procedure TCodeBuffer.Reserve(N,Extra: Integer);
begin
  if (N < 0) or (Cnt < 0) or (N > High(Integer)-Cnt) then
    raise ERangeError.Create('invalid inCmd allocation');
  if Cnt+N > Length(Code) then
    SetLength(Code,Length(Code)+4096+Extra);
end;

procedure TCodeBuffer.B(N: Integer);
begin
  Reserve(1,0);
  Code[Cnt] := N and 255;
  Inc(Cnt);
end;

procedure TCodeBuffer.W(N: Integer);
begin
  Reserve(2,0);
  Code[Cnt] := N and 255;
  Code[Cnt+1] := (N shr 8) and 255;
  Inc(Cnt,2);
end;

function TCodeBuffer.New_Code(N: Integer): Integer;
begin
  Reserve(N,N);
  Result := Cnt;
  Inc(Cnt,N);
end;
end.
