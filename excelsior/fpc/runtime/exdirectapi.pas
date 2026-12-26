unit ExDirectApi;
{$mode objfpc}{$H+}{$modeswitch nestedprocvars}
interface

{ A compiled procedure owns its Pascal temporaries. Only values live across
  a call or control-flow join travel through the shared MX calling convention.
  The memory and port arrays have fixed sizes for the lifetime of a task. }
type
  TDirectContext = record
    Words,Ports,Frame,Mask,ProcessBase: PLongInt;
    Bytes: PByte;
    Finished: PBoolean;
    Check: function(V: Int64): Integer is nested;
    Global,Target,Reserve: function(N: Integer): Integer is nested;
    ByteIndex,ExternalAddress,ExternalWord,Token: function(A,B: Integer): Integer is nested;
    Pool,Argument,Take: function: Integer is nested;
    ResultWord,Store,Release,RestoreValues,Step,Graphics,Interrupt: procedure(N: Integer) is nested;
    Trap: procedure(const Reason: string) is nested;
    Enter,Invoke,WritePort: procedure(A,B: Integer) is nested;
    CopyWords,ForwardWords: procedure(A,B,C: Integer) is nested;
    CompareText: procedure(A,B: Integer; out Left,Right: Integer) is nested;
    SaveValues,ReturnFrame,IndirectCall,TransferProcess,Idle,
      StaticDisk,TestResetByte,ResetPorts: procedure is nested;
    BoxesIntersect: procedure is nested;
    BitTransfer,BitField: procedure(WithMode: Boolean) is nested;
  end;

function RealValue(Bits: LongInt): Single; inline;
function RealBits(Value: Single): LongInt; inline;

implementation
function RealValue(Bits: LongInt): Single;
begin Move(Bits,Result,SizeOf(Result)) end;

function RealBits(Value: Single): LongInt;
begin Move(Value,Result,SizeOf(Result)) end;
end.
