procedure Run76(var PC: Integer; const D: TDirectContext);
const
  GuestNil = $7FFFFF80;
var
  N,Id,Last,Dest,Code,Field,Name,Status,Param,Pattern,MaxPattern: Integer;

  procedure CopyName(Op: Integer);
  begin
    D.WriteWord(Param,Dest);
    D.WriteWord(Param+1,Last);
    D.Service(Op,Id,Param);
  end;

  procedure JoinEntry;
  var Size: Integer;
  begin
    CopyName(WalkPath);
    if Last<=0 then Exit;
    if Last<D.Service(WalkSize,Id,0) then Exit;
    Size := 0;
    while (Size<Last) and (D.ReadByte(Dest,Size)<>0) do Inc(Size);
    if (Size=1) and (D.ReadByte(Dest,0)=Ord('.')) then Size := 0
    else if (Size<Last) and ((Size<>1) or (D.ReadByte(Dest,0)<>Ord('/'))) then begin
      D.WriteByte(Dest,Size,Ord('/'));
      Inc(Size);
    end;
    D.WriteWord(Param+2,Size);
    D.Service(WalkFile,Id,Param);
  end;

  procedure Substitute;
  var Source,Bound,I,Size,C: Integer;
  begin
    D.WriteWord(Param,Dest);
    D.WriteWord(Param+1,Last);
    if (MaxPattern< -1) or (MaxPattern>1048576) then D.Trap(2);
    D.Service(WalkSize,Id,0);
    { Patterns and output may name the same text. Retain the source
      for the duration of this call, including overlapping buffers. }
    Bound := 0;
    while (Bound<=MaxPattern) and (D.ReadByte(Pattern,Bound)<>0) do Inc(Bound);
    if (Bound>0) and (Dest<=Pattern+Bound div 4) and (Last>=0) and
       (Pattern<=Int64(Dest)+Last div 4) then begin
      Source := D.Reserve(Bound div 4+1);
      for I := 0 to Bound-1 do D.WriteByte(Source,I,D.ReadByte(Pattern,I));
      Pattern := Source;
    end;
    MaxPattern := Bound-1;
    Size := 0;
    I := 0;
    while (I<=MaxPattern) and (Size<Last) do begin
      C := D.ReadByte(Pattern,I);
      if C=0 then Break;
      Inc(I);
      if (C=Ord('\')) and (I<=MaxPattern) and (D.ReadByte(Pattern,I)=Ord('$')) then begin
        C := Ord('$');
        Inc(I);
      end else if (C=Ord('$')) and (I<=MaxPattern) then begin
        Source := D.ReadByte(Pattern,I);
        if (Source=Ord('.')) or (Source=Ord('@')) or
           ((Source>=Ord('0')) and (Source<=Ord('9'))) then begin
          D.WriteWord(Param+2,Size);
          D.WriteWord(Param+3,Source);
          Bound := D.Service(WalkRelative,Id,Param);
          if (Bound<Size) or (Bound>Last) then D.Trap(2);
          Size := Bound;
          Inc(I);
          Continue;
        end;
      end;
      D.WriteByte(Dest,Size,C);
      Inc(Size);
    end;
    if Last>=0 then D.WriteByte(Dest,Size,0);
  end;

begin
  N := 0;
  while (N<=16) and (FsWalkEntry[N]<>PC) do Inc(N);
  Code := 0;
  case N of
    0: begin
      D.WriteWord(D.Global(2),GuestNil);
      D.ResultWord(0);
    end;
    1: begin
      Field := D.Argument();
      Last := D.Argument();
      Name := D.Argument();
      Dest := D.Check(D.Argument());
      if (Last< -1) or (Last>1048576) then D.Trap(2);
      Param := D.Reserve(4);
      D.WriteWord(Param,Name);
      D.WriteWord(Param+1,Last);
      D.WriteWord(Param+2,Ord(Field<>0));
      Id := D.Service(WalkCreate,Param,Param+3);
      Code := D.ReadWord(Param+3);
      D.WriteWord(D.Global(3),D.ReadWord(Param+2));
      if Code=0 then D.WriteWord(Dest,Id) else D.WriteWord(Dest,GuestNil);
    end;
    2..4: D.TrapValue(1,256);
    5..16: begin
      if N=9 then Field := D.Check(D.Argument());
      if N in [7..10,12,13] then begin Last := D.Argument(); Dest := D.Argument() end;
      if N=10 then begin MaxPattern := D.Argument(); Pattern := D.Argument() end;
      if N in [14,16] then Field := D.Check(D.Argument());
      if N=16 then Id := D.ReadWord(Field) else Id := D.Argument();
      if N in [5,15,16] then D.Service(WalkClose,Id,0);
      case N of
        5: begin
          Status := D.Reserve(1);
          D.ResultWord(D.Service(WalkAdvance,Id,Status));
          Code := D.ReadWord(Status);
        end;
        6: D.ResultWord(D.Service(WalkDir,Id,0));
        7,8,9,10,12,13: begin
          Param := D.Reserve(4);
          D.WriteWord(Param,Dest);
          D.WriteWord(Param+1,Last);
          D.WriteWord(Param+2,0);
          case N of
            7: CopyName(WalkPath);
            8: CopyName(WalkBase);
            9: begin
              Status := D.Service(WalkRead,Id,Param);
              if Status<>0 then D.WriteWord(Field,D.Service(WalkMode,Id,0));
              D.ResultWord(Status);
            end;
            10: Substitute;
            12: JoinEntry;
            13: CopyName(WalkFile);
          end;
        end;
        11: D.Service(WalkReset,Id,0);
        14: D.WriteWord(Field,D.Service(WalkMode,Id,0));
        15: D.Service(WalkReset,Id,1);
        16: begin
          D.Service(WalkFree,Id,0);
          D.WriteWord(Field,GuestNil);
        end;
      end;
    end;
  else D.Trap(1) end;
  D.WriteWord(D.Global(4),Ord(Code=0));
  D.WriteWord(D.Global(5),Code);
  D.ReturnFrame();
end;
