{ Coordinate conventions of ../src/users/leo/game/videoGames.m. The Labtam
  origin is at the lower left. Text scan lines are stored top first. }
{$I usrlabtam.inc}

type
  TBitmapFont = record
    Width,Height,Reserved: Integer;
    Rows: array[0..255,0..11] of Cardinal
  end;

procedure BeginVideo(var Frame: TPanel; var Font: TBitmapFont; Group: Integer);
begin
  Terminal.Gui(guiGameResources,Group,0,nil);
  Frame.Palette:=LabColours;
  ClearPanel(Frame);
  if FileSize('FONT10.fnt',High(Integer))<SizeOf(Font) then StdIO.Fail('font load failed');
  ReadAt('FONT10.fnt',0,@Font,SizeOf(Font));
  if (Font.Width<>10) or (Font.Height<>12) then StdIO.Fail('invalid FONT10.fnt')
end;

procedure Display(const Frame: TPanel);
begin
  Terminal.Gui(guiIndexedFrame,Width,Height,@Frame)
end;

procedure Letter(var Frame: TPanel; const Font: TBitmapFont; X,Y,Plane,Code: Integer);
var I,J,T: Integer;
    Row: Cardinal;
begin
  if (X<0) or (Y<0) or (X>Width-10) or (Y>Height-12) then Exit;
  for I:=0 to 11 do begin
    Row:=Font.Rows[Code,I];
    T:=Height-12-Y+I;
    for J:=X to X+9 do begin
      if Odd(Row) then Frame.Pixels[T,J]:=Frame.Pixels[T,J] or Plane
      else Frame.Pixels[T,J]:=Frame.Pixels[T,J] and not Plane;
      Row:=Row shr 1
    end
  end
end;

procedure PutText(var Frame: TPanel; const Font: TBitmapFont; X,Y,Plane: Integer;
                  const Text: ShortString);
var I: Integer;
begin
  for I:=1 to Length(Text) do begin
    Letter(Frame,Font,X,Y,Plane,Ord(Text[I]));
    Inc(X,10)
  end
end;

function Decimal(V,Pad: Integer; Fill: AnsiChar=' '): ShortString;
var Buf: array[0..10] of AnsiChar;
    N,I: Integer;
    D,Q: Cardinal;
begin
  D:=Cardinal(V);
  if V<0 then D:=0-D;
  N:=Length(Buf);
  repeat
    Q:=D div 10;
    Dec(N);
    Buf[N]:=Chr(Ord('0')+D-Q*10);
    D:=Q
  until D=0;
  if V<0 then begin Dec(N); Buf[N]:='-' end;
  I:=0;
  while I<Pad-(Length(Buf)-N) do begin Inc(I); Result[I]:=Fill end;
  while N<Length(Buf) do begin Inc(I); Result[I]:=Buf[N]; Inc(N) end;
  Result[0]:=Chr(I)
end;

function Quotient(V,D: Cardinal): Cardinal; inline;
begin
  Result:=V div D
end;

function Remainder(V,D: Cardinal): Cardinal; inline;
begin
  Result:=V-(V div D)*D
end;

{$ifndef CHESS}
{ GameRandom in tools/game_sources.py embeds users/leo/game/Random.m
  once for the lifetime of the program, including restarts. }
type
  TGenerator = record A,B: Integer end;

procedure Seed(out R: TGenerator);
begin
  R.A:=30000;
  R.B:=17000
end;

function NextValue(var R: TGenerator): Integer;
begin
  Result:=((R.A+R.B) and $7FFF)*2;
  if Result>$7FFF then Dec(Result,$7FFF);
  R.A:=R.B;
  R.B:=Result
end;
{$endif}
