{$I exuserlegacytext.inc}
{$I exuserlegacyfileops.inc}

procedure RunLegacy(var PC: Integer; const D: TDirectContext);
const
  NoHandler = $7FFFFF80;
  AfterError = 1000;
  BlockSize = 4096;
  { Each invocation saves its error and expression stack height (SP).
    The kernel tracks callback nesting separately. }
  PathWords = 5;
  StateWords = PathWords+2;
  MessageWords = 64;
var
  P,Code,OnError,F,Dest,Dir,Address,Last,Msg,Count,Kind,N,Base: Integer;
  Name: TGuestText;

  function BlockOp: Integer;
  var Size,Block,Offset,Used: Integer;
  begin
    Size := 0;
    Count := 0;
    Offset := 0;
    if PC in [10,16] then Size := D.Argument();
    if PC in [11,12] then begin
      Count := D.Argument();
      Dest := D.Argument();
      Block := D.Argument();
      if (Block<0) or (Block>ftFileLimit div BlockSize) then D.Service(ftFault,ftBadBlock,0);
      Offset := Block*BlockSize;
      SetTransfer(D,P,Dest,Count,Offset);
      Size := Offset+Count;
    end;
    F := D.Argument();
    Kind := D.Service(ftDescriptor,F,0);
    if Kind=0 then Exit(ftBadDesc);
    if (Size<0) or (Size>ftFileLimit) then Exit(ftTooLarge);
    if (PC in [10,12,16,17]) and (Kind=ftLive) then begin
      Result := D.Service(ftModify,F,0);
      if Result<>0 then Exit;
    end;
    Result := 0;
    case PC of
      2: Result := D.Service(ftClose,F,0);
      9: D.ResultWord(D.Service(ftEof,F,0));
      10: Result := D.Service(ftSetEnd,F,Size);
      11,12: if Count>0 then begin
        if Kind=ftLive then begin
          D.WriteWord(P+3,Offset);
          D.WriteWord(P+4,0);
          Result := D.Service(ftSeek,F,P+3);
          if Result<>0 then Exit;
        end;
        if PC=12 then Result := D.Service(ftWrite,F,P)
        else begin
          Result := D.Service(ftRead,F,P);
          Used := D.ReadWord(P+1);
          if (Result=ftNoData) and (Used>0) then Result := 0;
          if Result=0 then begin
            if (Used<0) or (Used>Count) then D.Trap(2);
            if Used<Count then System.FillChar(PByte(@D.MX[Dest])[Used],Count-Used,0);
          end;
        end;
      end;
      16: if Kind=ftLive then Result := D.Service(ftExtend,F,Size);
      17: if Kind=ftLive then Result := D.Service(ftCut,F,D.Service(ftEof,F,0));
    end;
  end;

  function LinkFile: Integer;
  begin
    F := D.Argument();
    TakePath(D,P);
    Dir := D.Argument();
    if (Dir<0) or (Dir>D.Service(ftDirCount,0,0)) then Exit(ftBadDesc);
    D.WriteWord(P+2,Dir);
    case D.Service(ftDescriptor,F,0) of
      ftLive: Result := D.Service(ftLink,F,P);
      ftTemporary: begin
        Result := D.Service(ftSaveNew,F,P);
        { Early PED uses Link for both Save and Save As. }
        if (Result=ftDuplicate) and (D.Service(ftSession,0,0) in [ftQuitOnEOF,ftOverwrite]) then
          Result := D.Service(ftRewrite,F,P);
        if Result=0 then Result := D.Service(ftOpenPending,F,P);
      end;
    else Result := ftBadDesc end;
  end;

begin
  if PC=AfterError then begin
    P := D.Frame+4;
    if (P<=4) or (P>D.Limit-StateWords-MessageWords) or
       (D.Reserve(0)<>P+StateWords+MessageWords) or
       (D.Service(ftEndCallback,D.ReadWord(P+PathWords+1),0)<>0) then
      D.Service(ftFault,ftBadCallback,0);
    D.Service(ftSetError,D.ReadWord(P+PathWords),0);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  if PC=1 then begin D.ResultWord(0); D.ReturnFrame(); Exit end;
  P := D.Reserve(StateWords);
  NoName(D,P);
  Code := 0;
  OnError := NoHandler;
  case PC of
    2,9,10,11,12,16,17: Code := BlockOp;
    3,4,5,8: begin
      if PC in [5,8] then OnError := D.Argument();
      if PC<>3 then TakePath(D,P);
      Dest := D.Check(D.Argument());
      if (PC=4) and (D.Argument()<>0) then Code := ftBadDesc
      else if PC=3 then D.WriteWord(Dest,D.Service(ftPending,0,0))
      else Code := D.Service(ftOpenRead,P,Dest);
    end;
    6: Code := LinkFile;
    13,14: begin
      TakeBuffer(D,P+3);
      if D.Argument()<>0 then begin
        Code := D.Service(ftError,0,0);
        if PC=13 then begin
          D.WriteWord(P,D.ReadWord(P+3));
          D.WriteWord(P+1,D.ReadWord(P+4));
          D.Service(ftFatalPath,Code,P);
        end;
        D.Service(ftDiagnostic,Code,P);
        D.ResultWord(1);
      end else if PC=14 then D.ResultWord(0);
      D.ReturnFrame();
      Exit;
    end;
    15: begin
      OnError := D.Argument();
      Last := D.Argument();
      Address := D.Argument();
      Name := GuestText(D,Address,Last,True);
      Dest := D.Check(D.Argument());
      if D.Argument()<>0 then Code := ftBadDesc
      else begin
        Dir := D.Service(ftInsertDir,Address,Last);
        Name := Contents(D,Name);
        Base := Name.Size;
        while (Base>0) and not (Name.Data[Base-1] in ['/','\',':']) do Dec(Base);
        D.WriteWord(Dest,Dir);
        if Name.Data<>nil then begin
          N := Name.Size-Base;
          if N>Last then N := Last;
          if N>0 then System.Move(Name.Data[Base],Name.Data^,N);
          Name.Data[N] := #0;
        end;
      end;
    end;
  else D.Trap(1) end;

  if (PC=9) and (Code=0) then begin D.ReturnFrame(); Exit end;
  D.Service(ftSetError,Code,0);
  if (Code<>0) and (OnError<>0) and (OnError<>NoHandler) then begin
    Msg := D.Reserve(MessageWords);
    D.WriteWord(P+3,Msg);
    D.WriteWord(P+4,255);
    D.WriteWord(P+PathWords,Code);
    D.WriteWord(P+PathWords+1,D.Service(ftBeginCallback,0,0));
    D.Service(ftDiagnostic,Code,P);
    D.Store(OnError);
    D.ResultWord(Msg);
    D.ResultWord(255);
    PC := AfterError;
    D.IndirectCall();
    Exit;
  end;
  if PC in [9,10] then begin
    if Code<>0 then D.Service(ftFatalPath,Code,0);
  end else D.ResultWord(Ord(Code<>0));
  D.ReturnFrame();
end;
