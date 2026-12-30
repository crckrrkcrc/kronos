unit ExUserDirect;
{$mode objfpc}{$H+}
{$modeswitch advancedrecords}
interface

{$I exioserviceids.inc}
{$I exwalkserviceids.inc}
{$I exfiletermids.inc}
{$I exdeviceids.inc}

const
  ioInstallReaction = 220;
  ioRemoveReaction = 221;
  ioRaiseReaction = 222;

{ AOT ABI follows ExArmFormat.ArmABI. Stubs holds the SVC entry addresses. MX points into the
  task's writable guest memory. Limit bounds direct access in guest words.
  The dispatcher refreshes Frame, the fast-path bounds and the continuation
  word at DataBase whenever it enters a user block. }
type
  TArmOperation = (
    aoReadWord,aoWriteWord,aoReadByte,aoWriteByte,aoAddWord,
    aoCheck,aoGlobal,aoReserve,aoExternalAddress,aoExternalWord,aoToken,
    aoPool,aoArgument,aoTake,aoResultWord,aoStore,aoRelease,aoRestoreValues,
    aoStep,aoTrap,aoEnter,aoInvoke,aoCopyWords,aoForwardWords,aoCompareText,
    aoSaveValues,aoReturnFrame,aoIndirectCall,aoFinish,
    aoReadMask,aoReadProcessBase,aoWriteMask,aoReadPort,aoWritePort,
    aoGraphics,aoInterrupt,aoTransferProcess,aoIdle,aoStaticDisk,
    aoTestResetByte,aoResetPorts,aoBoxesIntersect,aoBitTransfer,aoBitField,
    aoTrapValue,aoTaskService
  );
  {$if Ord(aoTaskService)<>45}
    {$error Unexpected ARM task service number}
  {$endif}
  TTaskService = function(Op,A,B: Integer): Integer; cdecl;
  {$ifdef EX_RPI_BARE}
  TArmDirect = record
  {$else}
  TDirectContext = record
  {$endif}
    Frame: LongInt;
    {$ifndef EX_RPI_BARE}
    function ReadWord(Index: Int64): Integer;
    procedure WriteWord(Index: Int64; Value: Integer);
    function ReadByte(Address,Index: Integer): Byte;
    procedure WriteByte(Address,Index: Integer; Value: Byte);
    procedure AddWord(Index,Value: Integer);
    function Check(Value: Int64): Integer;
    function Global(N: Integer): Integer;
    function Pool: Integer;
    {$endif}
    case Boolean of
      False: (
        SlowReadWord: function(Index: Int64): Integer; cdecl;
        SlowWriteWord: procedure(Index: Int64; Value: Integer); cdecl;
        SlowReadByte: function(Address,Index: Integer): Byte; cdecl;
        SlowWriteByte: procedure(Address,Index: Integer; Value: Byte); cdecl;
        SlowAddWord: procedure(Index,Value: Integer); cdecl;
        SlowCheck: function(Value: Int64): Integer; cdecl;
        SlowGlobal,Reserve: function(N: Integer): Integer; cdecl;
        ExternalAddress,ExternalWord,Token: function(A,B: Integer): Integer; cdecl;
        SlowPool,Argument,Take: function: Integer; cdecl;
        ResultWord,Store,Release,RestoreValues,Step,Trap: procedure(N: Integer); cdecl;
        Enter,Invoke: procedure(A,B: Integer); cdecl;
        CopyWords,ForwardWords: procedure(A,B,C: Integer); cdecl;
        CompareText: procedure(A,B: Integer; out Left,Right: Integer); cdecl;
        SaveValues,ReturnFrame,IndirectCall,Finish: procedure; cdecl;
        ReadMask,ReadProcessBase: function: Integer; cdecl;
        WriteMask: procedure(N: Integer); cdecl;
        ReadPort: function(N: Integer): Integer; cdecl;
        WritePort: procedure(A,B: Integer); cdecl;
        Graphics,Interrupt: procedure(N: Integer); cdecl;
        TransferProcess,Idle,StaticDisk,TestResetByte,ResetPorts,BoxesIntersect: procedure; cdecl;
        BitTransfer,BitField: procedure(WithMode: Boolean); cdecl;
        TrapValue: procedure(Kind,Value: Integer); cdecl;
      );
      True: (
        { ABI 7 clients use these fixed offsets even when a new service
          is appended to the task context. }
        Stubs: array[aoReadWord..aoTrapValue] of Pointer;
        MX: PLongInt;
        Limit,VideoPoll,GlobalBase,GlobalLimit,PoolBase: Integer;
        Service: TTaskService;
      );
  end;
function RealValue(Bits: LongInt): Single; inline;
function RealBits(Value: Single): LongInt; inline;

implementation
{$ifndef EX_RPI_BARE}
{ Ordinary addresses belong to this task's mapped MX array. Keep process
  cell zero, video registers and translated I/O on the kernel path. }
function TDirectContext.Check(Value: Int64): Integer;
begin
  if (Value>0) and (Value<Limit) and (Value<>VideoPoll) then Exit(Integer(Value));
  Result := SlowCheck(Value)
end;

function TDirectContext.ReadWord(Index: Int64): Integer;
begin
  if (Index>0) and (Index<Limit) and (Index<>VideoPoll) then Exit(MX[Integer(Index)]);
  Result := SlowReadWord(Index)
end;

procedure TDirectContext.WriteWord(Index: Int64; Value: Integer);
begin
  if (Index>0) and (Index<Limit) and (Index<>VideoPoll) then MX[Integer(Index)] := Value
  else SlowWriteWord(Index,Value)
end;

procedure TDirectContext.AddWord(Index,Value: Integer);
begin
  if (Index>0) and (Index<Limit) and (Index<>VideoPoll) then
    MX[Index] := Integer(Int64(MX[Index])+Value)
  else SlowAddWord(Index,Value)
end;

function TDirectContext.ReadByte(Address,Index: Integer): Byte;
begin
  if (Address>0) and (Address<Limit) and (Index>=0) and (Index<(Limit-Address)*4) then
    Exit(PByte(MX)[Address*4+Index]);
  Result := SlowReadByte(Address,Index)
end;

procedure TDirectContext.WriteByte(Address,Index: Integer; Value: Byte);
begin
  if (Address>0) and (Address<Limit) and (Index>=0) and (Index<(Limit-Address)*4) then
    PByte(MX)[Address*4+Index] := Value
  else SlowWriteByte(Address,Index,Value)
end;

function TDirectContext.Global(N: Integer): Integer;
begin
  if (N>=0) and (N<GlobalLimit) then Exit(GlobalBase+N);
  Result := SlowGlobal(N)
end;

function TDirectContext.Pool: Integer;
begin Result := PoolBase end;
{$endif}

function RealValue(Bits: LongInt): Single;
var Value: Single absolute Bits;
begin Result := Value end;

function RealBits(Value: Single): LongInt;
var Bits: LongInt absolute Value;
begin Result := Bits end;
end.
