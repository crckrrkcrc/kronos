unit ExWordArena;
{$mode objfpc}{$H+}
interface

type
  { Addresses are word indices. Index zero is reserved for NIL. }
  ADDRESS = LongInt;
  TWordArena = class
  private
    FWords: array of LongInt;
    FLock: TRTLCriticalSection;
  protected
    procedure Lock;
    procedure Unlock;
    function At(a: ADDRESS; words: LongInt): Pointer;
  public
    constructor Create(words: LongInt);
    destructor Destroy; override;
    function ValidBytes(a: ADDRESS; offset,count: Integer): Boolean;
    procedure ReadBytes(a: ADDRESS; offset: Integer; var dest; count: Integer);
    procedure WriteBytes(a: ADDRESS; offset: Integer; const source; count: Integer);
    function ReadWord(a: ADDRESS): LongInt;
    procedure WriteWord(a: ADDRESS; value: LongInt);
  end;

implementation
uses SysUtils;

constructor TWordArena.Create(words: LongInt);
begin
  inherited Create;
  InitCriticalSection(FLock);
  if words<1 then raise ERangeError.Create('Empty word arena');
  SetLength(FWords,Int64(words)+1);
end;

destructor TWordArena.Destroy;
begin
  DoneCriticalSection(FLock);
  inherited Destroy;
end;

procedure TWordArena.Lock;
begin EnterCriticalSection(FLock) end;

procedure TWordArena.Unlock;
begin LeaveCriticalSection(FLock) end;

function TWordArena.At(a: ADDRESS; words: LongInt): Pointer;
begin
  if (a<1) or (words<1) or (Int64(a)+words>Length(FWords)) then
    raise ERangeError.Create('Invalid word span');
  Result := @FWords[a];
end;

function TWordArena.ValidBytes(a: ADDRESS; offset,count: Integer): Boolean;
begin
  Result := (a>0) and (offset>=0) and (count>=0) and
            (Int64(a)*4+offset+count<=Int64(Length(FWords))*4);
end;

procedure TWordArena.ReadBytes(a: ADDRESS; offset: Integer; var dest; count: Integer);
begin
  if not ValidBytes(a,offset,count) then raise ERangeError.Create('Invalid byte span');
  if count>0 then Move(PByte(@FWords[a])[offset],dest,count);
end;

procedure TWordArena.WriteBytes(a: ADDRESS; offset: Integer; const source; count: Integer);
begin
  if not ValidBytes(a,offset,count) then raise ERangeError.Create('Invalid byte span');
  if count>0 then Move(source,PByte(@FWords[a])[offset],count);
end;

function TWordArena.ReadWord(a: ADDRESS): LongInt;
begin Result := PLongInt(At(a,1))^ end;

procedure TWordArena.WriteWord(a: ADDRESS; value: LongInt);
begin PLongInt(At(a,1))^ := value end;
end.
