  { Generated roots keep the original slots. Only the selected root gets
    an executable image and a private copy of its MX data and imports. }
  procedure LoadArmRoot(Slot: Integer; const Name,Stem: string;
    var Image: TCodeModule; const ExpectedImports: array of Integer);
  var Target: Integer;
  begin
    { The default launcher passes the unqualified command (bcad). Another
      root with the same module name, bcad.473, requires its explicit slot. }
    if (EntryIndex<>Slot) and ((EntryIndex<>-1) or (EntryName<>Stem)) then Exit;
    if Name<>EntryName then raise ECommandError.Create('invalid ARM binding '+EntryName);
    for Target in ExpectedImports do
      if (Target<0) or (Target>=Length(Modules)) or (Target=Slot) then
        raise ECommandError.Create('invalid ARM import slot');
    OpenArm(Stem,ArmAOT,True);
    try
      ArmImage.InitModule(Slot,Name,Image,ExpectedImports);
    except
      on E: ELoadError do raise ECommandError.Create(ArmPath+': '+E.Message);
    end;
    ArmSlot := Slot;
  end;

  procedure RunArmRoot(var Counter: Integer; const API: TDirectContext);
  type TRunArm = procedure(var Counter: Integer; const API: TDirectContext);
  begin
    if (ArmImage=nil) or (Current<>ArmSlot) then Trap('unloaded ARM module');
    TRunArm(ArmImage.Entry)(Counter,API);
  end;
