unit ExUsers;
{$mode objfpc}{$H+}
interface

type
  TUserCode = Word;

function PackUser(Uid,Gid: Integer; Privileged: Boolean): TUserCode;
function UserId(Code: TUserCode): Integer;
function GroupId(Code: TUserCode): Integer;
function SuperUser(Code: TUserCode): Boolean;
procedure UnpackUser(Code: TUserCode; out Uid,Gid: Integer; out Privileged: Boolean);
function CanRead(Code: TUserCode; Protection: Cardinal): Boolean;
function CanExecute(Code: TUserCode; Protection: Cardinal): Boolean;
function CanWrite(Code: TUserCode; Protection: Cardinal): Boolean;
function Rights(Protection: Cardinal): string;

implementation

function PackUser(Uid,Gid: Integer; Privileged: Boolean): TUserCode;
begin
  Result := ((Uid and 127) shl 8) or (Gid and 127) or (Ord(Privileged) shl 7);
end;

function UserId(Code: TUserCode): Integer;
begin
  Result := (Code shr 8) and 127;
end;

function GroupId(Code: TUserCode): Integer;
begin
  Result := Code and 127;
end;

function SuperUser(Code: TUserCode): Boolean;
begin
  Result := (Code = 0) or ((Code and $80) <> 0);
end;

procedure UnpackUser(Code: TUserCode; out Uid,Gid: Integer; out Privileged: Boolean);
begin
  Uid := UserId(Code);
  Gid := GroupId(Code);
  Privileged := SuperUser(Code);
end;

function Allowed(Code: TUserCode; Protection,Mask: Cardinal): Boolean;
var Owner: TUserCode;
    Shift: Integer;
begin
  if SuperUser(Code) then Exit(True);
  Owner := Protection shr 16;
  if UserId(Code) = UserId(Owner) then Shift := 0
  else if GroupId(Code) = GroupId(Owner) then Shift := 4
  else Shift := 8;
  { BIO._enable: a set bit denies access. }
  Result := (Protection and (Mask shl Shift)) = 0;
end;

function CanRead(Code: TUserCode; Protection: Cardinal): Boolean;
begin
  Result := Allowed(Code,Protection,4);
end;

function CanExecute(Code: TUserCode; Protection: Cardinal): Boolean;
begin
  Result := Allowed(Code,Protection,1);
end;

function CanWrite(Code: TUserCode; Protection: Cardinal): Boolean;
begin
  Result := Allowed(Code,Protection,2);
end;

function Rights(Protection: Cardinal): string;
var I,J: Integer;
begin
  Result := '--rwxrwxrwx';
  if Protection and $4000 <> 0 then Result[1] := 'p';
  if Protection and $8000 <> 0 then Result[2] := 'u';
  for I := 0 to 2 do
    for J := 0 to 2 do
      if Protection and (1 shl (4*I+J)) <> 0 then Result[5+3*I-J] := '-';
end;
end.
