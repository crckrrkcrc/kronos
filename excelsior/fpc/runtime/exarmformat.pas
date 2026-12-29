unit ExArmFormat;
{$mode objfpc}{$H+}{$B-}
interface
uses SysUtils, ExDefCode;

const
  ArmVersion = $03000000 or K_cur_vers; { local CPU 3, defCode version 2 }
  ArmMagic = $314D5241; { ARM1, little endian }
  ArmABI = 7; { TArmApi, TDirectContext and SVC calling conventions }
  ArmCLI = 1;
  ArmAOT = 2;
  ArmShell = 3;
  ArmLibrary = 4;

type
  EArmFormat = class(Exception);
  { The defCode prefix uses 32-bit words. Its pool, ARM image, multiglobals
    and named imports are followed by metadata, ABS32 offsets and this trailer.
    All sizes and offsets in the ARM extension are bytes. }
  TArmHeader = packed record
    Magic, ABI, Kind, ImageSize, TextSize, Entry, RelocCount, MetaSize: LongWord;
    Checksum: LongWord; { FNV-1a over the file with the final word zeroed }
  end;
  TArmImport = record
    Name: string;
    Stamp: Cardinal;
  end;
  TArmImports = array of TArmImport;
  TArmBinding = record
    Name: string[96];
    Stamp: Cardinal;
    Slot: Integer;
  end;
  TArmLayout = record
    Code: T_code_ptr;
    Header: ^TArmHeader;
    Name: string;
    Stamp: Cardinal;
    Imports: TArmImports;
    ImageOffset,RelocOffset,MetaOffset,Extra: Integer;
  end;

function ResolveArmImport(const Catalogue: array of TArmBinding; const Item: TArmImport): Integer;
procedure ReadArmImports(const Data: TBytes; var Pos: Integer; Limit,Count: Integer;
                         out Imports: TArmImports);
procedure ParseArm(const Data: TBytes; Kind: Cardinal; out Layout: TArmLayout);
procedure RelocateArm(const Data: TBytes; const Layout: TArmLayout; Base: PtrUInt);

implementation
uses ExCodeFormat;

procedure Invalid(const Detail: string);
begin
  raise EArmFormat.Create('invalid .cod '+Detail);
end;

function ResolveArmImport(const Catalogue: array of TArmBinding; const Item: TArmImport): Integer;
var L,H,M,Cmp: Integer;
begin
  L := 0;
  H := High(Catalogue);
  while L<=H do
  begin
    M := L+(H-L) div 2;
    Cmp := CompareStr(Item.Name,Catalogue[M].Name);
    if Cmp<0 then H := M-1
    else if Cmp>0 then L := M+1
    else
    begin
      if Item.Stamp<>Catalogue[M].Stamp then Invalid('import version '+Item.Name);
      Exit(Catalogue[M].Slot);
    end;
  end;
  Invalid('missing import '+Item.Name);
end;

function ReadArmName(const Data: TBytes; var Pos: Integer; Limit: Integer): string;
var Start: Integer;
begin
  Start := Pos;
  while (Pos<Limit) and (Data[Pos]<>0) do
  begin
    if (Data[Pos]<33) or (Data[Pos]=47) or (Data[Pos]>126) or (Pos-Start>=255) then Invalid('name');
    Inc(Pos);
  end;
  if (Pos=Start) or (Pos>=Limit) then Invalid('name');
  SetString(Result,PAnsiChar(@Data[Start]),Pos-Start);
  repeat
    if (Pos>=Limit) or (Data[Pos]<>0) then Invalid('name padding');
    Inc(Pos);
  until Pos mod 4=0;
end;

procedure ReadArmImports(const Data: TBytes; var Pos: Integer; Limit,Count: Integer;
                         out Imports: TArmImports);
var I: Integer;
begin
  if (Pos<0) or (Pos mod 4<>0) or (Limit>Length(Data)) or (Limit<Pos) or
     (Count<0) or (Count>255) or (Count>(Limit-Pos) div 8) then Invalid('import count');
  SetLength(Imports,Count);
  for I := 0 to Count-1 do
  begin
    if Limit-Pos<8 then Invalid('import');
    Imports[I].Stamp := PCardinal(@Data[Pos])^;
    Inc(Pos,4);
    Imports[I].Name := ReadArmName(Data,Pos,Limit);
  end;
end;

{ FNV-1a multiplies modulo 2^32 even on a 64-bit host. }
{$push}{$Q-}{$R-}
function ArmChecksum(const Data: TBytes): Cardinal;
var I: Integer;
begin
  Result := $811C9DC5;
  for I := 0 to High(Data)-4 do Result := (Result xor Data[I])*16777619;
  for I := 1 to 4 do Result := Result*16777619;
end;
{$pop}

procedure ParseArm(const Data: TBytes; Kind: Cardinal; out Layout: TArmLayout);
var Pos,Limit,I,Offset,Count,Previous,Size: Integer;
    C: T_code_ptr;
    H: ^TArmHeader;
begin
  Limit := Length(Data)-SizeOf(TArmHeader);
  if (Limit<SizeOf(T_code_rec)) or (Length(Data)>MaxGraphBytes) or
     (Limit mod 4<>0) then Invalid('size');
  C := @Data[0];
  H := @Data[Limit];
  if (C^.f_vers<>ArmVersion) or (H^.Magic<>ArmMagic) or (H^.ABI<>ArmABI) or
     (H^.Kind<>Kind) or not (Kind in [ArmCLI,ArmAOT,ArmShell,ArmLibrary]) then
    Invalid('type or ABI');
  if (C^.f_size<>Length(Data) div 4) or (C^.f_str_size<1) or
     (C^.f_str_size>(Limit-SizeOf(T_code_rec)) div 4) then Invalid('size');
  Layout.Code := C;
  Layout.Header := H;
  Layout.Stamp := Cardinal(C^.f_def_time);
  Pos := SizeOf(T_code_rec);
  Layout.ImageOffset := Pos+4*C^.f_str_size;
  Layout.Name := ReadArmName(Data,Pos,Layout.ImageOffset);
  Pos := Layout.ImageOffset;
  if (H^.ImageSize>Cardinal(Limit-Pos)) or (H^.ImageSize mod 4<>0) or
     (C^.f_code_size<>Integer(H^.ImageSize div 4)) or
     (H^.TextSize>H^.ImageSize) or (H^.TextSize mod 4<>0) or
     (H^.Entry>=H^.TextSize) or (H^.Entry mod 4<>0) then Invalid('section or entry');
  Inc(Pos,H^.ImageSize);
  if H^.RelocCount>Cardinal((Limit-Pos) div 4) then Invalid('relocation count');
  Layout.RelocOffset := Limit-4*H^.RelocCount;
  if H^.MetaSize>Cardinal(Layout.RelocOffset-Pos) then Invalid('metadata size');
  Layout.MetaOffset := Layout.RelocOffset-H^.MetaSize;
  if (H^.MetaSize mod 4<>0) or ((Kind in [ArmCLI,ArmShell]) and (H^.MetaSize<>0)) or
     ((Kind=ArmAOT) and ((C^.f_no_proc<1) or (C^.f_no_proc<>Integer(H^.MetaSize div 4)))) or
     ((Kind<>ArmAOT) and ((C^.f_no_proc<>0) or (C^.f_no_mg<>0))) then Invalid('metadata size');
  if ArmChecksum(Data)<>H^.Checksum then Invalid('checksum');
  Count := C^.f_no_exts;
  if (Count<1) or (Count>256) or ((Kind in [ArmCLI,ArmShell]) and (Count<>1)) or
     (C^.f_glo_size<Count+2) or (C^.f_glo_size>MaxGraphBytes div 4) or
     (C^.f_no_mg<0) or (C^.f_no_mg>(Layout.MetaOffset-Pos) div 8) then Invalid('module layout');
  Layout.Extra := 0;
  for I := 1 to C^.f_no_mg do
  begin
    Offset := PInteger(@Data[Pos])^;
    Size := PInteger(@Data[Pos+4])^;
    if (Offset<2) or (Offset>=C^.f_glo_size-Count) or (Size<0) or
       (Size>MaxGraphBytes div 4-C^.f_glo_size-Layout.Extra) then Invalid('multiglobal');
    Inc(Layout.Extra,Size);
    Inc(Pos,8);
  end;
  ReadArmImports(Data,Pos,Layout.MetaOffset,Count-1,Layout.Imports);
  if Pos<>Layout.MetaOffset then Invalid('import size');
  Previous := -1;
  for I := 0 to Integer(H^.RelocCount)-1 do
  begin
    Offset := PInteger(@Data[Layout.RelocOffset+4*I])^;
    if (Offset<=Previous) or (Offset mod 4<>0) or
       (Offset>Integer(H^.ImageSize)-4) then Invalid('relocation offset');
    Previous := Offset;
    if PCardinal(@Data[Layout.ImageOffset+Offset])^>=H^.ImageSize then Invalid('relocation target');
  end;
end;

procedure RelocateArm(const Data: TBytes; const Layout: TArmLayout; Base: PtrUInt);
var I: Integer;
    Offset: Cardinal;
begin
  if (Base=0) or (Base mod 4<>0) or
     (Base>High(PtrUInt)-Layout.Header^.ImageSize) then Invalid('load address');
  Move(Data[Layout.ImageOffset],Pointer(Base)^,Layout.Header^.ImageSize);
  for I := 0 to Integer(Layout.Header^.RelocCount)-1 do
  begin
    Offset := PCardinal(@Data[Layout.RelocOffset+4*I])^;
    Inc(PCardinal(Base+Offset)^,Cardinal(Base));
  end;
end;

end.
