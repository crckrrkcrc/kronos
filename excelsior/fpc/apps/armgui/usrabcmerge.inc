  procedure Merge(FileName: PAnsiChar);
  var Incoming,Previous: TArmEntry;
      InputCount,Added,I,At,J,BaseCount: Integer;
      Pending: TSlot;
      InputPath: array[0..255] of AnsiChar;
      Existing,Take: Boolean;
  begin
    if LengthOf(FileName)>High(InputPath) then StdIO.Fail('dictionary name too long',FileName);
    CopyText(FileName,@InputPath);
    J:=LengthOf(@InputPath);
    while (J>0) and not (InputPath[J-1] in ['.','/']) do Dec(J);
    if (J>0) and (InputPath[J-1]='.') then Dec(J) else J:=LengthOf(@InputPath);
    if J+4>High(InputPath) then StdIO.Fail('dictionary name too long',FileName);
    CopyText('.abc',@InputPath[J]);
    R.Source:=@InputPath;
    if BIO.CopyOp(cmStat,0,@R)=copyMissing then begin
      {$ifdef VOC}
      StdIO.Fail('Missing dictionary')
      {$else}
      Print('Dictionary '); Print(FileName); Print(' not found.'#10);
      Exit
      {$endif}
    end;
    InputCount:=BIO.FileOp(arSource,0,FileName);
    Stamps(@InputPath,InputCount,True);
    BaseCount:=Count; Added:=0; At:=0;
    for I:=0 to InputCount-1 do begin
      BIO.FileOp(arInput,I,@Incoming);
      while At<BaseCount do begin
        Fetch(At,Previous);
        if Compare(@Previous.Key,@Incoming.Key)>=0 then Break;
        Inc(At)
      end;
      Existing:=False;
      if At<BaseCount then Existing:=Compare(@Previous.Key,@Incoming.Key)=0;
      Take:=True;
      if Existing then begin
        Fetch(At,Previous);
        Take:=Compare(@Previous.Value,@Incoming.Value)<>0;
        if Take then begin
          Print(#27'[H'#27'[J'); Found:=0;
          {$ifndef VOC} DateText(Map[At].Stamp); {$endif}
          Show(Previous,Map[At].Stamp);
          Print(#10); {$ifndef VOC} DateText(SourceTimes[I]); {$endif} Show(Incoming,SourceTimes[I]);
          Take:=not Confirm(#10'  Do you want first translation?')
        end
      end;
      if Take then begin
        if Existing then Change(Incoming,At,SourceTimes[I],True)
        else begin
          Change(Incoming,Count,SourceTimes[I],False);
          Map[Count-1].Offset:=At
        end;
        Inc(Added); {$ifndef VOC} Number(Added); Print(#13) {$endif}
      end
    end;
    { Assign final positions before moving either sorted run. }
    At:=0;
    for I:=BaseCount to Count-1 do begin
      while At<Map[I].Offset do begin
        Map[At].Offset:=At+I-BaseCount;
        Inc(At)
      end;
      Map[I].Offset:=At+I-BaseCount
    end;
    while At<BaseCount do begin
      Map[At].Offset:=At+Count-BaseCount;
      Inc(At)
    end;
    for I:=0 to Count-1 do
      while Map[I].Offset<>I do begin
        J:=Map[I].Offset;
        Pending:=Map[J];
        Map[J]:=Map[I];
        Map[I]:=Pending
      end;
    { Keep the original snapshot alive until the monitor is closed.
      Changed entries reside in the task's private block store. }
    for I:=0 to Original-1 do BIO.FileOp(arKeep,I,nil);
    BIO.FileOp(arFinish,0,nil);
    {$ifdef VOC}
    Inc(AddedTotal,Added)
    {$else}
    Save;
    Print(FileName); Print(' '); Number(Added,4); Print(' words'#10)
    {$endif}
  end;
