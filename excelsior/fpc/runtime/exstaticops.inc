  { XD operands use byte lengths and 512-byte sector offsets. Delegate access
    checks and media ownership to the calling task's file table. }
  procedure StaticDisk;
  var N,W,Sector,D,Action: Integer;
      R: TXDRequest;
      Bytes: TBytes;
      Status: Cardinal;
  begin
    N:=Pop; W:=Pop; Sector:=Pop; D:=Pop; Action:=Pop;
    if (D<0) or (D>7) then begin Push(0); Exit end;
    R:=Default(TXDRequest);
    R.Drn:=D;
    case Action of
      1: R.Op:=rqMount;
      2: R.Op:=rqUnmount;
      3: begin Addr(W); R.Op:=rqGetSpec end;
      4,5: begin
        if (N<=0) or (N mod xdSectorSize<>0) or (Sector<0) then begin Push(0); Exit end;
        Addr(W); Addr(Int64(W)+(N-1) div 4);
        R.Ofs:=Sector;
        R.Len:=N div xdSectorSize;
        SetLength(Bytes,N);
        if Action=4 then R.Op:=rqRead else
        begin
          R.Op:=rqWrite;
          System.Move(Mem[W],Bytes[0],N);
        end;
      end;
    else Push(0); Exit end;
    Status:=Task.Files.DoIO('xd'+IntToStr(D),R,Bytes);
    if Status=K_ok then
      case Action of
        3: Mem[W]:=R.DSecs div 8;
        4: System.Move(Bytes[0],Mem[W],N);
      end;
    Push(Ord(Status=K_ok));
  end;

  procedure BoxesIntersect;
  var X,Y: Integer;
    function LowHalf(V: Integer): Integer;
    begin Result:=SmallInt(V and $ffff) end;
    function HighHalf(V: Integer): Integer;
    begin Result:=SmallInt(V shr 16) end;
  begin
    X:=Addr(Pop); Y:=Addr(Pop);
    Addr(X+1); Addr(Y+1);
    Push(Ord((LowHalf(Mem[Y])<=LowHalf(Mem[X+1])) and
             (HighHalf(Mem[Y])<=HighHalf(Mem[X+1])) and
             (LowHalf(Mem[X])<=LowHalf(Mem[Y+1])) and
             (HighHalf(Mem[X])<=HighHalf(Mem[Y+1]))));
  end;

  {$I exstaticgraphics.inc}
