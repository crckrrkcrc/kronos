unit ExRpiBoot;
{$mode objfpc}{$H+}
interface
implementation

uses ExBareHeap, SysUtils, ExBCM2835, UnicodeData, ExUserArm;

procedure InitTLS; external name 'EX_BARE_INIT_TLS';
procedure PascalMain; external name 'PASCALMAIN';

var
  HeapStart: Byte; external name '_bss_end';
  HeapLimit: Byte; external name '__ex_heap_limit';

procedure KernelEntry; public name 'EX_BARE_ENTRY';
begin
  InstallUserMMU;
  InstallBareHeap(@HeapStart,@HeapLimit);
  InitTLS;
  PascalMain;
end;

function Ticks64: QWord; public name 'EX_BARE_TICKS64';
const
  Timer: PBCM2835SystemTimerRegisters = Pointer(BCM2835_SYSTEM_TIMER_REGS_BASE);
var Hi, Lo: LongWord;
begin
  repeat
    Hi := Timer^.CHI;
    Lo := Timer^.CLO;
  until Timer^.CHI=Hi;
  Result := ((QWord(Hi) shl 32) or Lo) div 1000;
end;

procedure Delay(Milliseconds: Cardinal);
var Started: QWord;
begin
  Started := Ticks64;
  while Ticks64-Started<Milliseconds do ;
end;

function StandardCodePage(const Kind: TStandardCodePageEnum): TSystemCodePage;
begin
  Result := 1252;
end;

function UpperUnit(Ch: WideChar): Word;
begin
  Result := Word(GetProps(Word(Ch))^.SimpleUpperCase);
  if Result=0 then Result := Word(Ch);
end;

function CompareUnits(const A,B: UnicodeString; Options: TCompareOptions): PtrInt;
var I,N: SizeInt;
    Left,Right: Word;
begin
  N := Length(A);
  if Length(B)<N then N := Length(B);
  for I := 1 to N do begin
    if A[I]=B[I] then Continue;
    if coIgnoreCase in Options then begin
      Left := UpperUnit(A[I]);
      Right := UpperUnit(B[I]);
    end else begin
      Left := Word(A[I]);
      Right := Word(B[I]);
    end;
    if Left<>Right then Exit(PtrInt(Left)-PtrInt(Right));
  end;
  Result := Length(A)-Length(B);
end;

function CompareBytesN(A,B: PChar; MaxLen: PtrUInt): PtrInt;
begin
  while MaxLen<>0 do begin
    Result := PtrInt(Ord(A^))-PtrInt(Ord(B^));
    if (Result<>0) or (A^=#0) then Exit;
    Inc(A);
    Inc(B);
    Dec(MaxLen);
  end;
  Result := 0;
end;

function CompareBytes(A,B: PChar): PtrInt;
begin
  Result := CompareBytesN(A,B,High(PtrUInt));
end;

{ fpwidestring calls the previous manager when no collation is installed.
  AnsiString can contain #0, unlike the zero-terminated StrComp arguments. }
function CompareAnsi(const A,B: AnsiString): PtrInt;
var I,N: SizeInt;
begin
  N := Length(A);
  if Length(B)<N then N := Length(B);
  for I := 1 to N do
    if A[I]<>B[I] then Exit(PtrInt(Ord(A[I]))-PtrInt(Ord(B[I])));
  Result := Length(A)-Length(B);
end;

procedure InitStrings;
var Manager: TUnicodeStringManager;
begin
  { osFileSystem loads fpwidestring after this unit. Keep the RTL's
    conversion callbacks and supply the early boot comparisons. }
  GetUnicodeStringManager(Manager);
  Manager.GetStandardCodePageProc := @StandardCodePage;
  Manager.CompareUnicodeStringProc := @CompareUnits;
  Manager.CompareStrAnsiStringProc := @CompareAnsi;
  Manager.StrLCompAnsiStringProc := @CompareBytesN;
  Manager.StrCompAnsiStringProc := @CompareBytes;
  SetUnicodeStringManager(Manager);
end;

initialization
  InitStrings;
  SleepHandler := @Delay;
end.
