unit ExFonts;
{$mode objfpc}{$H+}{$B-}
interface
uses SysUtils, ExValues;

type
  TFontCell = class(TCell)
  private
    Bits: TBytes;
    IsPacked: Boolean;
    Base: array[0..255] of LongInt;
  public
    W,H,Space: Integer;
    CellW,CellH,CellX,CellY,PropW,PropX: array[0..255] of Byte;
    procedure UnpackGlyphs;
    procedure ClearAbsentCells;
    procedure PackGlyphs;
    procedure SetRows(C: Integer; const Rows: array of Cardinal);
    function CopyGlyph(C: Integer; Source: TFontCell; FromChar: Integer): Boolean;
    function Encode: TBytes;
    function Ink(C,X,Y: Integer): Boolean;
    function Advance(C: Integer): Integer;
    function Measure(const S: RawByteString; const Op: string): Integer;
  end;

function NewFont(W,H,First,Last,Flags: Integer): ICell;
function DecodeFont(const Data: array of Byte): ICell;
function DefaultFont: ICell;
function FontOf(const Ref: ICell): TFontCell;

implementation
uses Math;

function FontOf(const Ref: ICell): TFontCell;
begin
  if not Ref.V.HasTarget or not (Ref.V.Deref.V is TFontCell) then
    raise EMxFault.Create('Invalid Fonts.FONT');
  Result := TFontCell(Ref.V.Deref.V);
end;

function NewFont(W,H,First,Last,Flags: Integer): ICell;
var F: TFontCell;
    D: ICell;
    I,Size: Integer;
begin
  Result := nil;
  if (W<1) or (H<1) or (W>256) or (H>256) or (First<0) or
     (Last>255) or (First>Last) or (((Flags and 4)=0) and ((W>32) or (H>32))) then Exit;
  F := TFontCell.Create;
  D := F;
  F.Kind := 'defFont.FNTD';
  F.IsPacked := (Flags and 4)<>0;
  F.W := W; F.H := H;
  if Odd(Flags) then F.Space := W div 2 else F.Space := W;
  Size := 0;
  FillChar(F.Base,SizeOf(F.Base),$FF);
  if (Flags and 4)=0 then begin
    Size := H*(Last-First+1);
    SetLength(F.Bits,Size*4);
    for I := First to Last do begin
      F.Base[I] := (I-First)*H*32;
      F.CellW[I] := W; F.CellH[I] := H;
    end;
  end;
  F.AddField('W',Num(W)); F.AddField('H',Num(H));
  F.AddField('state',Num(Flags)); F.AddField('size',Num(Size));
  F.AddField('space',Num(F.Space));
  F.AddField('fchar',Character(First)); F.AddField('lchar',Character(Last));
  F.AddField('bline',Num(0)); F.AddField('uline',Num(0));
  Result := Builtin('ADR',[D]);
end;

function DecodeFont(const Data: array of Byte): ICell;
var F: TFontCell;
    D: ICell;
    Flags,First,Last,Size,I,N,Stride,P: Integer;
  function WordAt(Offset: Integer): LongInt;
  begin
    Result := Data[Offset] or (Data[Offset+1] shl 8) or
      (Data[Offset+2] shl 16) or (LongInt(Data[Offset+3]) shl 24);
  end;
  procedure Table(var Dest: array of Byte);
  begin
    Move(Data[P],Dest[First],N);
    Inc(P,Stride);
  end;
begin
  Result := nil;
  if (Length(Data)<40) or (WordAt(0)<>$544E4F46) then Exit;
  Flags := WordAt(4); First := WordAt(16); Last := WordAt(20); Size := WordAt(32);
  if (Size<0) or (Size>Length(Data) div 4) then Exit;
  D := NewFont(WordAt(8),WordAt(12),First,Last,Flags);
  if D=nil then Exit;
  F := FontOf(D);
  N := Last-First+1;
  Stride := (N+3) and not 3;
  P := 40;
  if P+Int64(Size)*4+Ord(Odd(Flags))*2*Stride+
     Ord((Flags and 4)<>0)*(4*Stride+4*N)>Length(Data) then Exit;
  if (Flags and 4)<>0 then begin
    Table(F.CellW); Table(F.CellH); Table(F.CellY); Table(F.CellX);
    for I := First to Last do begin
      F.Base[I] := WordAt(P); Inc(P,4);
      { bcSpec.fnt has an absent glyph with nonzero cell dimensions. }
      if F.Base[I]=-1 then Continue;
      if (F.CellW[I]*F.CellH[I]>0) and ((F.Base[I]<0) or
        (Int64(F.Base[I])+F.CellW[I]*F.CellH[I]>Int64(Size)*32)) then Exit;
    end;
  end else if Size<>N*F.H then Exit;
  SetLength(F.Bits,Size*4);
  if Size>0 then Move(Data[P],F.Bits[0],Size*4);
  Inc(P,Size*4);
  if Odd(Flags) then begin Table(F.PropW); Table(F.PropX) end;
  F.Field('size').V.N := Size;
  F.Field('bline').V.N := WordAt(24); F.Field('uline').V.N := WordAt(28);
  Result := D;
end;

function DefaultFont: ICell;
const Data: array[0..3335] of Byte = ({$I font6x14.inc});
begin Result := DecodeFont(Data) end;

procedure TFontCell.UnpackGlyphs;
var Rows: TBytes;
    First,Last,C,X,Y,Bit: Integer;
begin
  if not IsPacked or (W>32) or (H>32) then Exit;
  First := Field('fchar').V.N; Last := Field('lchar').V.N;
  SetLength(Rows,(Last-First+1)*H*4);
  for C := First to Last do begin
    if (CellW[C]=0) and (CellH[C]=0) then PropW[C] := 0;
    for Y := 0 to H-1 do
      for X := 0 to W-1 do if Ink(C,X,Y) then begin
        Bit := ((C-First)*H+H-1-Y)*32+X;
        Rows[Bit div 8] := Rows[Bit div 8] or (1 shl (Bit mod 8));
      end;
    Base[C] := (C-First)*H*32;
  end;
  Bits := Rows;
  IsPacked := False;
  Field('state').V.N := Field('state').V.N and not 4;
  Field('size').V.N := Length(Bits) div 4;
end;

procedure TFontCell.ClearAbsentCells;
var C: Integer;
begin
  for C:=0 to 255 do if Base[C]<0 then begin CellW[C]:=0; CellH[C]:=0 end;
end;

procedure TFontCell.PackGlyphs;
var First,Last,C,I,X,Y,L,R,B,T,Limit,P: Integer;
    Rows: TBytes;
    Keys: array[0..255] of RawByteString;
    Key: RawByteString;
begin
  if IsPacked then Exit;
  Initialize(Keys);
  First := Field('fchar').V.N; Last := Field('lchar').V.N;
  SetLength(Rows,Length(Bits)); P:=0;
  for C:=First to Last do begin
    L:=W; R:=-1; B:=H; T:=-1; Limit:=W;
    if Field('state').V.N and 3=1 then Limit:=Min(W,PropW[C]);
    for Y:=0 to H-1 do
      for X:=0 to Limit-1 do if Ink(C,X,Y) then begin
        L:=Min(L,X); R:=Max(R,X); B:=Min(B,Y); T:=Max(T,Y);
      end;
    if R<0 then begin
      Base[C]:=-1; CellW[C]:=0; CellH[C]:=0; CellX[C]:=0; CellY[C]:=0;
      PropW[C]:=0; Continue;
    end;
    CellX[C]:=L; CellY[C]:=B; CellW[C]:=R-L+1; CellH[C]:=T-B+1;
    Key:=Chr(CellW[C])+Chr(CellH[C]);
    for Y:=T downto B do
      for X:=L to R do Key:=Key+Chr(Ord(Ink(C,X,Y)));
    I:=First;
    while (I<C) and (Keys[I]<>Key) do Inc(I);
    if I<C then begin Base[C]:=Base[I]; Continue end;
    Keys[C]:=Key; Base[C]:=P;
    for I:=3 to Length(Key) do begin
      if Key[I]<>#0 then Rows[P div 8]:=Rows[P div 8] or (1 shl (P mod 8));
      Inc(P);
    end;
  end;
  while (First<Last) and (Base[First]<0) do Inc(First);
  while (Last>First) and (Base[Last]<0) do Dec(Last);
  Field('fchar').V.N:=First; Field('lchar').V.N:=Last;
  SetLength(Rows,((P+31) div 32)*4);
  Bits:=Rows; IsPacked:=True;
  Field('state').V.N:=Field('state').V.N or 4;
  Field('size').V.N:=Length(Bits) div 4;
end;

procedure TFontCell.SetRows(C: Integer; const Rows: array of Cardinal);
var I: Integer;
begin
  if IsPacked or (C<0) or (C>255) or (Base[C]<0) or (Length(Rows)<H) then
    raise EMxFault.Create('Invalid font rows');
  for I:=0 to H*4-1 do Bits[Base[C] div 8+I]:=Byte(Rows[I div 4] shr (8*(I mod 4)));
end;

function TFontCell.CopyGlyph(C: Integer; Source: TFontCell; FromChar: Integer): Boolean;
var Repack: Boolean; X,Y: Integer; Rows: array[0..31] of Cardinal;
begin
  Result:=False;
  if (C<Field('fchar').V.N) or (C>Field('lchar').V.N) or
     (FromChar<Source.Field('fchar').V.N) or (FromChar>Source.Field('lchar').V.N)
     or (W>32) or (H>32) then Exit;
  FillChar(Rows,SizeOf(Rows),0);
  for Y:=0 to H-1 do
    for X:=0 to W-1 do if Source.Ink(FromChar,X,Y) then
      Rows[H-1-Y]:=Rows[H-1-Y] or (Cardinal(1) shl X);
  Repack:=IsPacked; UnpackGlyphs;
  SetRows(C,Rows);
  PropW[C]:=Source.PropW[FromChar]; PropX[C]:=Source.PropX[FromChar];
  CellW[C]:=W; CellH[C]:=H; CellX[C]:=0; CellY[C]:=0;
  if Repack then PackGlyphs;
  Result:=True;
end;

function TFontCell.Encode: TBytes;
var First,Last,GlyphCount,Stride,P,I,Flags: Integer; Data: TBytes;
  procedure PutWord(V: Cardinal);
  var J: Integer;
  begin
    for J:=0 to 3 do begin Data[P]:=Byte(V shr (8*J)); Inc(P) end;
  end;
  procedure Table(const Values: array of Byte);
  begin Move(Values[First],Data[P],GlyphCount); Inc(P,Stride) end;
begin
  First:=Field('fchar').V.N; Last:=Field('lchar').V.N;
  if (First<0) or (Last>255) or (First>Last) then Exit(nil);
  GlyphCount:=Last-First+1; Stride:=(GlyphCount+3) and not 3;
  Flags:=Field('state').V.N;
  SetLength(Data,40+Length(Bits)+Ord(IsPacked)*(4*Stride+4*GlyphCount)+Ord(Odd(Flags))*2*Stride);
  P:=0;
  PutWord($544E4F46); PutWord(Flags); PutWord(W); PutWord(H);
  PutWord(First); PutWord(Last); PutWord(Field('bline').V.N); PutWord(Field('uline').V.N);
  PutWord(Length(Bits) div 4); PutWord(Field('space').V.N);
  if IsPacked then begin
    Table(CellW); Table(CellH); Table(CellY); Table(CellX);
    for I:=First to Last do PutWord(Cardinal(Base[I]));
  end;
  if Length(Bits)>0 then Move(Bits[0],Data[P],Length(Bits));
  Inc(P,Length(Bits));
  if Odd(Flags) then begin Table(PropW); Table(PropX) end;
  Result:=Data;
end;

function TFontCell.Ink(C,X,Y: Integer): Boolean;
var Bit: Integer;
begin
  if Base[C]<0 then Exit(False);
  if IsPacked then begin
    Dec(X,CellX[C]); Dec(Y,CellY[C]);
    if (X<0) or (Y<0) or (X>=CellW[C]) or (Y>=CellH[C]) then Exit(False);
    Bit := Base[C]+(CellH[C]-1-Y)*CellW[C]+X;
  end else begin
    if (X<0) or (Y<0) or (X>=W) or (Y>=H) then Exit(False);
    Bit := Base[C]+(H-1-Y)*32+X;
  end;
  Result := Odd(Bits[Bit div 8] shr (Bit mod 8));
end;

function TFontCell.Advance(C: Integer): Integer;
begin
  Result := PropW[C];
  if Result=0 then Result := Space;
end;

function TFontCell.Measure(const S: RawByteString; const Op: string): Integer;
var I,C,X,Edge: Integer;
begin
  Result := 0;
  if S='' then Exit;
  X := PropX[Ord(S[1])];
  if Op='margin' then Exit(X);
  if (Op='lenght') or not Odd(Field('state').V.N) then begin
    for I := 1 to Length(S) do Inc(Result,Advance(Ord(S[I])));
    Exit;
  end;
  for I := 1 to Length(S) do begin
    C := Ord(S[I]);
    Edge := X+CellX[C]+CellW[C]-PropX[C];
    if Edge>Result then Result := Edge;
    Inc(X,Advance(C));
  end;
end;
end.
