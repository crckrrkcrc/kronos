unit ExBareMemory;
{$mode objfpc}{$H+}{$B-}
interface

type
  TBoardMemory = record
    Physical,Arm,Video: Cardinal;
  end;

{$ifdef EX_RPI_TEST_CONTEXT}
function DecodeMemory(ArmBase,ArmSize,VideoBase,VideoSize: Cardinal; out Info: TBoardMemory): Boolean;
{$endif}
procedure InitBoardMemory(AvailableStart: PtrUInt);
function BoardMemory: TBoardMemory;

implementation
uses ExBCM2835, ExBareHeap;

type
  TMemoryRequest = array[0..12] of LongWord;

const
  Request: TMemoryRequest = (SizeOf(TMemoryRequest),0,
    BCM2835_MBOX_TAG_GET_ARM_MEMORY,8,0,0,0,
    BCM2835_MBOX_TAG_GET_VC_MEMORY,8,0,0,0,0);

var
  Storage: array[0..SizeOf(TMemoryRequest)+14] of Byte;
  Memory: TBoardMemory;
  MainTop: Byte; external name '__ex_main_top';

function DecodeMemory(ArmBase,ArmSize,VideoBase,VideoSize: Cardinal; out Info: TBoardMemory): Boolean;
begin
  Info := Default(TBoardMemory);
  if (ArmBase<>0) or (ArmSize<PtrUInt(@MainTop)) or (ArmSize>VideoBase) or
     (VideoBase>=BCM2835_PERIPHERALS_BASE) or (VideoSize=0) or
     (VideoSize>BCM2835_PERIPHERALS_BASE-VideoBase) then Exit(False);
  Info.Arm := ArmSize;
  Info.Video := VideoSize;
  if ArmSize=VideoBase then Info.Physical := ArmSize+VideoSize;
  Result := True;
end;

procedure InitBoardMemory(AvailableStart: PtrUInt);
var Msg: ^TMemoryRequest;
begin
  Msg := Pointer((PtrUInt(@Storage)+15) and not PtrUInt(15));
  Msg^ := Request;
  if not MailboxRequest(Msg,SizeOf(Request)) or
     (Msg^[2]<>Request[2]) or (Msg^[3]<>8) or (Msg^[4]<>BCM2835_MBOX_TAG_RESPONSE_CODE or 8) or
     (Msg^[7]<>Request[7]) or (Msg^[8]<>8) or (Msg^[9]<>BCM2835_MBOX_TAG_RESPONSE_CODE or 8) or
     (Msg^[12]<>0) then Exit;
  if DecodeMemory(Msg^[5],Msg^[6],Msg^[10],Msg^[11],Memory) and
     (AvailableStart>=PtrUInt(@MainTop)) then
    ExtendBareHeap(AvailableStart,Memory.Arm);
end;

function BoardMemory: TBoardMemory;
begin
  Result := Memory;
end;

end.
