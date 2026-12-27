{ The caller supplies an exclusively owned file buffer. The image stays at a
  fixed address from relocation until the task's graph is destroyed. }
class function TLoader.load_arm(var image: TBytes; kind: Cardinal): TArmImage;
begin
  Result := TArmImage.Create;
  try
    Result.Data := image;
    image := nil;
    Result.Relocate(kind);
  except
    Result.Free;
    raise;
  end;
end;

function TArmImage.Bytes: Integer;
begin
  Result := Length(Data);
end;

{ ARM1176, 32 byte lines. Clean to the point of unification, drain writes,
  invalidate instruction cache and branch predictions, then flush prefetch. }
procedure PublishArmCode(First,Limit: PtrUInt); assembler; nostackframe;
asm
  bic r0, r0, #31
.Lclean_text:
  mcr p15, #0, r0, cr7, cr10, #1
  add r0, r0, #32
  cmp r0, r1
  bcc .Lclean_text
  mov r0, #0
  mcr p15, #0, r0, cr7, cr10, #4
  mcr p15, #0, r0, cr7, cr5, #0
  mcr p15, #0, r0, cr7, cr5, #6
  mcr p15, #0, r0, cr7, cr10, #4
  mcr p15, #0, r0, cr7, cr5, #4
end;

procedure InvalidArm(const Detail: string);
begin
  raise ELoadError.Create('invalid .arm '+Detail);
end;

{$push}{$Q-}
function ArmChecksum(const Data: TBytes): Cardinal;
var B: Byte;
begin
  Result := $811C9DC5;
  for B in Data do Result := (Result xor B)*16777619;
end;
{$pop}

procedure TArmImage.Relocate(Kind: Cardinal);
var I,Remaining: Integer;
    Sum,Offset,Previous: Cardinal;
    Word: PCardinal;
begin
  if (Bytes<SizeOf(TArmHeader)) or (Bytes>MaxGraphBytes) then InvalidArm('size');
  Header := @Data[0];
  if (Header^.Magic<>ArmMagic) or (Header^.ABI<>ArmABI) or
     (Header^.Kind<>Kind) then InvalidArm('type or ABI');
  Remaining := Bytes-SizeOf(TArmHeader);
  if (Header^.ImageSize>Cardinal(Remaining)) or (Header^.ImageSize mod 4<>0) or
     (Header^.TextSize>Header^.ImageSize) or (Header^.TextSize mod 4<>0) or
     (Header^.Entry>=Header^.TextSize) or (Header^.Entry mod 4<>0) then
    InvalidArm('section or entry');
  Dec(Remaining,Header^.ImageSize);
  if Header^.RelocCount>Cardinal(Remaining div 4) then InvalidArm('relocation count');
  Dec(Remaining,4*Header^.RelocCount);
  if (Header^.MetaSize<>Cardinal(Remaining)) or
     ((Kind=ArmCLI) and (Remaining<>0)) or
     ((Kind=ArmAOT) and (Remaining<SizeOf(TArmMeta))) then InvalidArm('metadata size');
  MetaOffset := Bytes-Remaining;
  Sum := Header^.Checksum;
  Header^.Checksum := 0;
  if ArmChecksum(Data)<>Sum then InvalidArm('checksum');
  Header^.Checksum := Sum;
  TextStart := PtrUInt(@Data[SizeOf(TArmHeader)]);
  TextEnd := TextStart+Header^.TextSize;
  Entry := Pointer(TextStart+Header^.Entry);
  Previous := 0;
  for I := 0 to Integer(Header^.RelocCount)-1 do
  begin
    Offset := WordAt(Data,(SizeOf(TArmHeader)+Header^.ImageSize) div 4+I);
    if (Offset mod 4<>0) or (Offset>Header^.ImageSize-4) or
       ((I>0) and (Offset<=Previous)) then InvalidArm('relocation offset');
    Previous := Offset;
    Word := PCardinal(TextStart+Offset);
    if Word^>=Header^.ImageSize then InvalidArm('relocation target');
    Inc(Word^,TextStart);
  end;
  PublishArmCode(TextStart,TextEnd);
end;

procedure TArmImage.InitModule(Slot: Integer; const Name: string;
  var M: TCodeModule; const ExpectedImports: array of Integer);
var Meta: ^TArmMeta;
    Pos,N,I,P,Offset,Size,Sum: Integer;
begin
  Meta := @Data[MetaOffset];
  if (Meta^.Slot<>Cardinal(Slot)) or (Meta^.ImportCount<>Cardinal(Length(ExpectedImports))) or
     (Meta^.ImportCount>256) then InvalidArm('module slot or imports');
  Pos := MetaOffset+SizeOf(TArmMeta);
  for I := 0 to High(ExpectedImports) do
  begin
    if (Bytes-Pos<4) or (WordAt(Data,Pos div 4)<>Cardinal(ExpectedImports[I])) then
      InvalidArm('import map');
    Inc(Pos,4);
  end;
  N := Bytes-Pos;
  if (N mod 4<>0) or (Meta^.Pool>Cardinal(N div 4)) or
     (Meta^.Procs=0) or (Meta^.Procs>Cardinal(N div 4)-Meta^.Pool) or
     (Meta^.Multi>(Cardinal(N div 4)-Meta^.Pool-Meta^.Procs) div 2) or
     (Meta^.Globals<Meta^.ImportCount+3) or (Meta^.Globals>MaxGraphBytes div 4) or
     (Meta^.Extra>MaxGraphBytes div 4-Meta^.Globals) then InvalidArm('module layout');
  P := Pos div 4+Meta^.Pool+Meta^.Procs;
  Sum := 0;
  for I := 0 to Integer(Meta^.Multi)-1 do
  begin
    Offset := WordAt(Data,P);
    Size := WordAt(Data,P+1);
    if (Offset<2) or (Offset>=Integer(Meta^.Globals-Meta^.ImportCount-1)) or
       (Size<0) or (Size>Integer(Meta^.Extra)-Sum) then InvalidArm('module globals');
    Inc(Sum,Size);
    Inc(P,2);
  end;
  if Sum<>Integer(Meta^.Extra) then InvalidArm('module extra size');
  M.Name := Name;
  M.Path := Name+'.arm';
  M.Pool := Meta^.Pool;
  M.Code := Meta^.Procs;
  M.Procs := Meta^.Procs;
  M.Multi := Meta^.Multi;
  M.Extra := Meta^.Extra;
  M.Globals := Meta^.Globals;
  SetLength(M.Imports,Length(ExpectedImports));
  for I := 0 to High(ExpectedImports) do M.Imports[I].Target := ExpectedImports[I];
  SetLength(M.Data,SizeOf(T_code_rec)+N);
  Move(Data[Pos],M.Data[SizeOf(T_code_rec)],N);
end;
