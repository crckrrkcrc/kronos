{ Host fixture for the translated osFiles client. TFiles dispatches the same
  descriptors as on the board, but the test supplies the byte endpoint. }
unit ExRpiDrivers;
{$mode objfpc}{$H+}
interface
uses ExDefErrors, osFiles, ExXDDriver;

var RpiFiles: TFiles;
function RpiPortPresent(const Name: string): Boolean;
function RpiRequestBuffer(const Name: string; var R: TXDRequest; out Offset,Bytes: Integer): Cardinal;

implementation

function RpiPortPresent(const Name: string): Boolean;
begin
  Result := (RpiFiles<>nil) and ((Name='mou0') or (Name='scr0') or (Name='key0') or (Name='tty0') or (Name='xd1'));
end;

{$I exrpirequest.inc}

end.
