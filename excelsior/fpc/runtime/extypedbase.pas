unit ExTypedBase;
{$mode objfpc}{$H+}
interface
uses SysUtils;

type
  EMxHalt = class(Exception)
    Status: Integer;
    constructor Create(Code: Integer);
  end;
  TMxBuffer = array of AnsiChar;
  { Host-facing types, independent of the guest's word layout. }
  TName16 = array[0..15] of AnsiChar;
  TIpRange = record
    &from, &to: LongInt;
  end;
  EModelFault = class(Exception);
  TModelKind = (signal, pin, externalpin, chip, chiptype, conductor, bus, picture);
  PModel = ^TModel;
  TModel = record
    Name: TName16;
    All, ExternalPins, Signals, TiedPins, Pins: Pointer;
    ChipType: PModel;
    Image,sType: Cardinal;
    cValue: LongInt;
    Host, Signal, Chip, Bus, TypeRef: PModel;
    ctX, ctY, PinX, PinY, EPinNo, PinNo, XB, YB, RB, No: LongInt;
    Kind: TModelKind;
  end;
  TVisitInfo = procedure(Item: PModel; Info: LongInt) of object;
  TVisitModel = procedure(Item: PModel) of object;
  PPinInfo = ^TPinInfo;
  TPinInfo = record
    x, y: LongInt;
    cu: Pointer;
    cno, tool: LongInt;
  end;
  PPackage = ^TPackage;
  TPackage = record
    x, y: LongInt;
    Name: TName16;
    pins: array[0..255] of TPinInfo;
  end;
  PPin = ^TPin;
  PChip = ^TChip;
  PSignal = ^TSignal;
  TPin = record
    no: LongInt;
    sig: PSignal;
    chp: PChip;
  end;
  TChip = record
    &type: PPackage;
    x,y,r,pno: LongInt;
    name: TName16;
    pins: array[0..255] of TPin;
  end;
  TPinList = array[0..65535] of PPin;
  PPinList = ^TPinList;
  TSignal = record
    name: TName16;
    pno: LongInt;
    pins: PPinList;
  end;
  TChipList = array[0..65535] of PChip;
  PChipList = ^TChipList;
  TSignalList = array[0..65535] of PSignal;
  PSignalList = ^TSignalList;
  PBoard = ^TBoard;
  TBoard = record
    chps: PChipList;
    sigs: PSignalList;
    cno,sno,x,y: LongInt;
    lays: Cardinal;
    Name: TName16;
  end;

procedure ClearText(var Buffer: array of AnsiChar);
function Name16(const Value: RawByteString): TName16;
function CopyBuffer(const Buffer: array of AnsiChar): TMxBuffer;
function BufferText(const Buffer: array of AnsiChar): RawByteString;
procedure PutText(var Buffer: array of AnsiChar; const Value: RawByteString);
procedure AppendText(var Buffer: array of AnsiChar; const Value: RawByteString);

procedure MxFail(Reason: LongInt);
function MxMask(Lo,Hi: LongInt): Cardinal;
function MxBits(V: Single): LongInt;
function MxReal(V: LongInt): Single;

implementation

constructor EMxHalt.Create(Code: Integer);
begin
  inherited CreateFmt('HALT %d',[Code]);
  Status := Code;
end;

procedure MxFail(Reason: LongInt);
begin raise EAssertionFailed.CreateFmt('MX assertion %d',[Reason]) end;

function MxMask(Lo,Hi: LongInt): Cardinal;
begin
  if (Lo<0) or (Hi>31) then MxFail(1);
  if Lo>Hi then Exit(0);
  Result := Cardinal(((QWord(1) shl (Hi-Lo+1))-1) shl Lo);
end;

function MxBits(V: Single): LongInt;
begin Move(V,Result,4) end;
function MxReal(V: LongInt): Single;
begin Move(V,Result,4) end;


procedure ClearText(var Buffer: array of AnsiChar);
begin PutText(Buffer,'') end;

function Name16(const Value: RawByteString): TName16;
begin PutText(Result,Value) end;

function CopyBuffer(const Buffer: array of AnsiChar): TMxBuffer;
begin
  Result := nil;
  SetLength(Result, Length(Buffer));
  if Length(Buffer)>0 then Move(Buffer[0],Result[0],Length(Buffer));
end;

function BufferText(const Buffer: array of AnsiChar): RawByteString;
var N: SizeInt;
begin
  N := 0;
  while (N<Length(Buffer)) and (Buffer[N]<>#0) do Inc(N);
  if N=0 then Exit('');
  SetString(Result,@Buffer[0],N);
end;

procedure PutText(var Buffer: array of AnsiChar; const Value: RawByteString);
var N: SizeInt;
begin
  N := Length(Value);
  if N>Length(Buffer) then raise ERangeError.Create('character array overflow');
  if N<>0 then Move(Value[1],Buffer[0],N);
  if N<Length(Buffer) then FillChar(Buffer[N],Length(Buffer)-N,0);
end;

procedure AppendText(var Buffer: array of AnsiChar; const Value: RawByteString);
begin
  PutText(Buffer,BufferText(Buffer)+Value);
end;
end.
