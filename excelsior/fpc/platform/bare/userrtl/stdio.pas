unit StdIO;
{$mode objfpc}{$H+}
interface

{ Count=-1 selects a zero-terminated string. Other counts are in bytes. }
procedure WriteString(Data: PAnsiChar; Count: LongInt=-1);
procedure Fail(Message: PAnsiChar; Detail: PAnsiChar=nil);
{$ifdef EX_ARM_SHELL}
procedure WriteNumber(Value: LongInt);
{$else}
procedure WriteNumber(Value: Cardinal);
{$endif}

implementation

uses ExProgram{$ifdef EX_ARM_SHELL}, ExArmShell{$endif};

procedure WriteString(Data: PAnsiChar; Count: LongInt);
begin
  {$ifdef EX_ARM_SHELL}
  CurrentApi^.Service(shWrite,Count,Data)
  {$else}
  with CurrentApi^ do Write(Context,Data,Count)
  {$endif}
end;

procedure Fail(Message,Detail: PAnsiChar);
begin
  {$ifdef EX_ARM_SHELL}
  CurrentApi^.Service(shFail,PtrInt(Detail),Message)
  {$else}
  with CurrentApi^ do Fail(Context,Message,Detail)
  {$endif}
end;

{$ifdef EX_ARM_SHELL}
procedure WriteNumber(Value: LongInt);
{$else}
procedure WriteNumber(Value: Cardinal);
{$endif}
var Buffer: array[0..10] of AnsiChar;
    Magnitude,Quotient: Cardinal;
    First: Integer;
begin
  {$ifdef EX_ARM_SHELL}
  { Keep Low(LongInt) representable throughout conversion. }
  if Value<0 then Magnitude := Cardinal(-(Value+1))+1
  else
  {$endif}
    Magnitude := Cardinal(Value);
  First := Length(Buffer);
  repeat
    Quotient := Magnitude div 10;
    Dec(First);
    Buffer[First] := AnsiChar(Ord('0')+(Magnitude-Quotient*10));
    Magnitude := Quotient
  until Magnitude=0;
  {$ifdef EX_ARM_SHELL}
  if Value<0 then
  begin
    Dec(First);
    Buffer[First] := '-'
  end;
  {$endif}
  WriteString(@Buffer[First],Length(Buffer)-First)
end;

end.
