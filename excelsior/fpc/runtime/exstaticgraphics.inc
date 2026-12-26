  { BMG numbers bits from the least significant bit of each 32-bit word.
    The drawing surface is private Kronos memory, never a host pointer. }
  procedure DrawBit(W,Offset,Mode: Integer; Value: Boolean);
  var Bit: Cardinal;
  begin
    if Offset<0 then Trap('negative pixel offset');
    W:=Addr(Int64(W)+Offset div 32);
    Bit:=Cardinal(1) shl (Offset and 31);
    if Mode and 4<>0 then Value:=not Value;
    if not Value then
    begin
      if (Mode and 3)=0 then Mem[W]:=Mem[W] and not LongInt(Bit);
      Exit;
    end;
    case Mode and 3 of
      0,1: Mem[W]:=Mem[W] or LongInt(Bit);
      2: Mem[W]:=Mem[W] xor LongInt(Bit);
      3: Mem[W]:=Mem[W] and not LongInt(Bit);
    end;
  end;

  procedure CopyBits(Dst,DOff,Src,SOff,Count,Mode: Integer);
  var N,J: Integer;
      Backwards: Boolean;
  begin
    if Count<=0 then Exit;
    if (SOff<0) or (DOff<0) then Trap(SysUtils.Format('negative bit offset %d %d width %d',[SOff,DOff,Count]));
    Addr(Src); Addr(Dst);
    Addr(Src+(Int64(SOff)+Count-1) div 32);
    Addr(Dst+(Int64(DOff)+Count-1) div 32);
    Backwards:=Int64(Dst)*32+DOff>Int64(Src)*32+SOff;
    for N:=0 to Count-1 do
    begin
      if Backwards then J:=Count-1-N else J:=N;
      DrawBit(Dst,DOff+J,Mode,Odd(Cardinal(Mem[Src+(SOff+J) div 32]) shr ((SOff+J) and 31)));
    end;
  end;

  procedure BitTransfer(WithMode: Boolean);
  var Dst,DOff,Src,SOff,Count,Mode: Integer;
  begin
    Count:=Pop; SOff:=Pop; Src:=Pop; DOff:=Pop; Dst:=Pop;
    if WithMode then Mode:=Pop else Mode:=0;
    CopyBits(Dst,DOff,Src,SOff,Count,Mode);
  end;

  procedure Graphics(Command: Integer);
  var Mode,Bmp,X,Y,U,V,W,H,F,N,T,D,Ch: Integer;

    procedure Surface;
    begin
      Bmp:=Addr(Pop); Addr(Bmp+3);
      Mode:=Pop;
      W:=Mem[Bmp]; H:=Mem[Bmp+1];
    end;

    procedure Pixel(P,Q: Integer; Value: Boolean);
    begin
      if (P>=0) and (P<W) and (Q>=0) and (Q<H) then
        DrawBit(Addr(Int64(Mem[Bmp+3])+Int64(Q)*Mem[Bmp+2]),P,Mode,Value);
    end;

    procedure Segment(ClipOnly: Boolean);
    var DX,DY,Step,Err,E2,FirstX,FirstY: Integer;
        Visible: Boolean;
    begin
      if X>U then
      begin
        D:=X; X:=U; U:=D;
        D:=Y; Y:=V; V:=D;
      end;
      if (Int64(U)-X>1048576) or (Abs(Int64(V)-Y)>1048576) then Trap('line bounds');
      DX:=U-X; DY:=-Abs(V-Y);
      if Y<V then Step:=1 else Step:=-1;
      Err:=DX+DY;
      Visible:=False;
      FirstX:=0; FirstY:=0;
      repeat
        if (X>=0) and (X<W) and (Y>=0) and (Y<H) then
        begin
          if not Visible then begin FirstX:=X; FirstY:=Y; Visible:=True end;
          if ClipOnly then begin Mem[T+2]:=X; Mem[T+3]:=Y end
          else Pixel(X,Y,True);
        end;
        if (X=U) and (Y=V) then Break;
        E2:=2*Err;
        if E2>=DY then begin Inc(Err,DY); Inc(X) end;
        if E2<=DX then begin Inc(Err,DX); Inc(Y,Step) end;
      until False;
      if ClipOnly then
      begin
        if Visible then begin Mem[T]:=FirstX; Mem[T+1]:=FirstY end;
        Push(Ord(Visible));
      end;
    end;

    procedure RoundStep;
    var R,DX,DY,J,Temp: Integer;
        Left,Right: Boolean;
    begin
      R:=T;
      if Command=7 then
      begin
        Addr(T+18); X:=Mem[T]; Y:=Mem[T+1]; Inc(R,7);
      end;
      Addr(R+2);
      if Command=9 then begin Addr(R+5); Mem[R+5]:=0 end
      else for J:=0 to 7 do
      begin
        DX:=Mem[R]; DY:=Mem[R+1];
        if (J>=4) and (DX=DY) then Continue;
        if (Odd(J) and (DX=0)) or ((J and 2<>0) and (DY=0)) then Continue;
        if Odd(J) then DX:=-DX;
        if J and 2<>0 then DY:=-DY;
        if J>=4 then begin Temp:=DX; DX:=DY; DY:=Temp end;
        if Command=7 then
        begin
          Left:=Int64(DY)*Mem[T+2]<=Int64(DX)*Mem[T+3];
          Right:=Int64(DY)*Mem[T+4]>=Int64(DX)*Mem[T+5];
          if Mem[T+18]<>0 then begin if not (Left or Right) then Continue end
          else if not (Left and Right) then Continue;
        end;
        Pixel(X+DX,Y+DY,True);
      end;
      Inc(Mem[R+2],Mem[R+1]); Inc(Mem[R+1]);
      if Mem[R+2]>=Mem[R] then
      begin
        if Command=9 then
        begin
          Mem[R+3]:=Mem[R]; Mem[R+4]:=Mem[R+1]-1; Mem[R+5]:=1;
        end;
        Dec(Mem[R+2],Mem[R]); Dec(Mem[R]);
      end;
    end;

    procedure TriangleStep;
    var Wide,Before,Carry: Boolean;
        Limit: Integer;
    begin
      Addr(T+11);
      Wide:=Mem[T+10]<>0; Before:=Mem[T+11]<>0;
      Limit:=1048576;
      repeat
        Dec(Limit);
        if Limit=0 then Trap('triangle bounds');
        Mem[T+3]:=Mem[T]; Mem[T+4]:=Mem[T+1];
        if Wide then
        begin
          Inc(Mem[T+2],Mem[T+6]); Inc(Mem[T],Mem[T+7]);
          Carry:=Mem[T+2]>=Mem[T+5];
          if Carry then begin Dec(Mem[T+2],Mem[T+5]); Inc(Mem[T+1],Mem[T+8]) end;
        end
        else
        begin
          Inc(Mem[T+2],Mem[T+5]); Inc(Mem[T+1],Mem[T+8]);
          Carry:=Mem[T+2]>=Mem[T+6];
          if Carry then begin Dec(Mem[T+2],Mem[T+6]); Inc(Mem[T],Mem[T+7]) end;
        end;
      until not Wide or Carry or (Mem[T]=Mem[T+9]);
      if not Before or (Wide and not Carry) then
      begin Mem[T+3]:=Mem[T]; Mem[T+4]:=Mem[T+1] end;
    end;

  begin
    case Command of
      0: begin
        H:=Pop; W:=Pop; Y:=Pop; X:=Pop;
        Push(Ord((X>=0) and (X<=W) and (Y>=0) and (Y<=H)));
      end;
      1: begin
        N:=Pop; Y:=Pop; X:=Pop; Surface;
        if N>1048576 then Trap('vertical line bounds');
        for D:=0 to N-1 do Pixel(X,Y+D,True);
      end;
      2: BitTransfer(True);
      3: begin
        Ch:=Pop and 255; F:=Addr(Pop); Addr(F+2);
        Y:=Pop; X:=Pop; Surface;
        N:=Mem[F+1] and 63;
        for V:=0 to N-1 do
        begin
          D:=Mem[Addr(Int64(Mem[F+2])+Ch*N+V)];
          for U:=0 to (Mem[F] and 31)-1 do Pixel(X+U,Y+V,Odd(D shr U));
        end;
      end;
      4: begin
        H:=Pop+1; W:=Pop+1; T:=Addr(Pop); Addr(T+3);
        X:=Mem[T]; Y:=Mem[T+1]; U:=Mem[T+2]; V:=Mem[T+3];
        Segment(True);
      end;
      5: begin V:=Pop; U:=Pop; Y:=Pop; X:=Pop; Surface; Segment(False) end;
      6: begin Y:=Pop; X:=Pop; T:=Addr(Pop); Surface; RoundStep end;
      7: begin T:=Addr(Pop); Surface; RoundStep end;
      8: begin T:=Addr(Pop); TriangleStep end;
      9: begin T:=Addr(Pop); RoundStep end;
    else Trap('invalid bitmap operation') end;
  end;
