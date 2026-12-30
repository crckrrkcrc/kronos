uses ExUserMath;
{$I exuserlegacytext.inc}

procedure Put(const Target: TGuestText; Source: PAnsiChar; N: Integer);
begin
  if Target.Data=nil then Exit;
  if N>Target.Size then N := Target.Size;
  if N>0 then System.Move(Source^,Target.Data^,N);
  Target.Data[N] := #0;
end;

{ Left and Right are byte counts. Relative to Dest the outputs span
  [0,Left) and [AtRight,AtRight+Right), with AtRight>=Left. If each
  write destroys the other input, the left output reads X bytes ahead
  and the right output reads Y bytes behind. Inside [Left-Y,Left+X)
  these offsets describe one rotation. Skip any gap between the outputs. }
procedure Pair(Dest,A,B: PAnsiChar; Left,Right,AtRight: Integer);
var X,Y,Base,Total,Stride,T,Seed,I,J: Integer;
    Saved: AnsiChar;
begin
  if (Right=0) or (Left=0) or (B>=Dest+Left) or (B+Right<=Dest) then begin
    if Left>0 then System.Move(A^,Dest^,Left);
    if Right>0 then System.Move(B^,Dest[AtRight],Right);
    Exit;
  end;
  if (A>=Dest+AtRight+Right) or (A+Left<=Dest+AtRight) then begin
    System.Move(B^,Dest[AtRight],Right);
    System.Move(A^,Dest^,Left);
    Exit;
  end;
  X := A-Dest;
  Y := Dest+AtRight-B;
  Base := Left-Y;
  Total := X+Y;
  if Base>0 then System.Move(A^,Dest^,Base);
  if Left+X<AtRight+Right then
    System.Move(B[Left+X-AtRight],Dest[Left+X],AtRight+Right-Left-X);
  { Stride is the GCD of X and Y. Each orbit needs just its first byte. }
  Stride := Total;
  T := X;
  while T<>0 do begin
    I := KronosDivide(Stride,T,kdMod);
    Stride := T;
    T := I;
  end;
  for Seed := Base to Base+Stride-1 do begin
    Saved := #0;
    if Seed>=0 then Saved := Dest[Seed];
    I := Seed;
    repeat
      if I<Left then J := I+X else J := I-Y;
      if ((I>=0) and (I<Left)) or ((I>=AtRight) and (I<AtRight+Right)) then begin
        { A negative seed belongs to the source before Dest. No write
          changes it, so read the original byte directly on wraparound. }
        if (J=Seed) and (Seed>=0) then Dest[I] := Saved
        else Dest[I] := Dest[J];
      end;
      I := J;
    until I=Seed;
  end;
end;

procedure Join(const Dest,First,Second: TGuestText);
var Left,Right: Integer;
begin
  if Dest.Data=nil then Exit;
  Left := First.Size;
  if Left>Dest.Size then Left := Dest.Size;
  Right := Second.Size;
  if Right>Dest.Size-Left then Right := Dest.Size-Left;
  Pair(Dest.Data,First.Data,Second.Data,Left,Right,Left);
  Dest.Data[Left+Right] := #0;
end;

procedure GetWord(const Dest,First,Second: TGuestText);
var Token: PAnsiChar;
    Start,Stop,Take,Rest,Offset,Count: Integer;
begin
  Start := 0;
  while (Start<First.Size) and (First.Data[Start]<=' ') do Inc(Start);
  Stop := Start;
  while (Stop<First.Size) and (First.Data[Stop]>' ') do Inc(Stop);
  Take := Stop-Start;
  if Take>Second.Size then Take := Second.Size;
  Token := First.Data+Start;
  while (Stop<First.Size) and (First.Data[Stop]<=' ') do Inc(Stop);
  { The remainder overwrites any part of the token in its output span,
    including its terminator. Only the surviving suffix needs a move. }
  Rest := First.Size-Stop;
  if Rest>Dest.Size then Rest := Dest.Size;
  if (Second.Data=nil) or (Dest.Data=nil) or (Second.Data<=Dest.Data) then begin
    Put(Second,Token,Take);
    Put(Dest,First.Data+Stop,Rest);
    Exit;
  end;
  Offset := Second.Data-Dest.Data;
  Count := Rest+1-Offset;
  if Count<0 then Count := 0;
  if Count>Take then Count := Take;
  Pair(Dest.Data,First.Data+Stop,Token+Count,Rest,Take-Count,Offset+Count);
  if Offset+Take>Rest then Dest.Data[Offset+Take] := #0;
  Dest.Data[Rest] := #0;
end;

procedure AppendByte(const Dest: TGuestText; var Size: Integer; Value: AnsiChar);
begin
  if Size<Dest.Size then begin
    Dest.Data[Size] := Value;
    Inc(Size);
  end;
end;

procedure InsertSpace(const Dest: TGuestText; var Size: Integer; Position: Integer);
begin
  if Position>=Dest.Size then Exit;
  if Size<Dest.Size then Inc(Size) else Size := Dest.Size;
  if Size>Position+1 then System.Move(Dest.Data[Position],Dest.Data[Position+1],Size-Position-1);
  Dest.Data[Position] := ' ';
end;

procedure DeleteBytes(Data: PAnsiChar; var Size: Integer; Position,Count: Integer);
begin
  if Count<=0 then Exit;
  if Count>Size-Position then Count := Size-Position;
  Dec(Size,Count);
  if Size>Position then System.Move(Data[Position+Count],Data[Position],Size-Position);
end;

procedure RunLegacy(var PC: Integer; const D: TDirectContext);
var Dest,First,Second: TGuestText;
    Position,Count,Size: Integer;
begin
  case PC of
    1: begin
      First := ArgumentText(D);
      D.ResultWord(First.Size);
    end;
    2: begin
      Dest := ArgumentText(D,True);
      Put(Dest,nil,0);
    end;
    3: begin
      First := ArgumentText(D);
      Dest := ArgumentText(D,True);
      Put(Dest,First.Data,First.Size);
    end;
    4: begin
      Second := ArgumentText(D);
      First := ArgumentText(D);
      { The caller keeps the first argument below the four-word call frame. }
      Dest := GuestText(D,D.ReadWord(D.Frame-1),D.ReadWord(D.Frame-2),True);
      Join(Dest,First,Second);
    end;
    5: begin
      Second := ArgumentText(D);
      Dest := ArgumentText(D,True);
      First := Contents(D,Dest);
      Join(Dest,First,Second);
    end;
    6..9: begin
      if PC=9 then Count := D.Argument() else Count := 1;
      Position := D.Argument();
      Dest := ArgumentText(D,True);
      Size := Contents(D,Dest).Size;
      if PC=6 then AppendByte(Dest,Size,AnsiChar(Position and 255))
      else begin
        if (Position<0) or (Position>Size) then D.Trap(2);
        if PC=8 then InsertSpace(Dest,Size,Position)
        else DeleteBytes(Dest.Data,Size,Position,Count);
      end;
      if Size>Dest.Size then Size := Dest.Size;
      if Dest.Data<>nil then Dest.Data[Size] := #0;
    end;
    10: begin
      Second := ArgumentText(D,True);
      Dest := ArgumentText(D,True);
      First := Contents(D,Dest);
      GetWord(Dest,First,Second);
    end;
  else D.Trap(1) end;
  D.ReturnFrame();
end;
