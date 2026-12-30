  { Turbo's six callbacks are synthetic procedure tokens. They are installed
    after the user initializer and are valid only for indirect calls. }
  const MyEditorSlot = 44;
        TurboHooks = [2,3,4,6,16,17];

  function TurboEditor(Slot: Integer): Boolean;
  begin
    Result := (Slot=MyEditorSlot) and (Slot<Length(Modules)) and
              (Globals[Slot]<>0) and (Modules[Slot].Name='myEditor') and
              (KernelIndex>=0) and ((EntryName='turbohi') or (EntryName='turbo2x'));
  end;

  function TurboHook(Slot,Token: Integer): Boolean;
  begin
    Result := ((Token and $FFFFFF)=MyEditorSlot+1) and
              (Integer(Cardinal(Token) shr 24)-32 in TurboHooks) and TurboEditor(Slot);
  end;

  procedure InstallTurboHooks;
  var Index: Integer;
  begin
    for Index in TurboHooks do
      Mem[Globals[MyEditorSlot]+Index] := ((32+Index) shl 24) or (MyEditorSlot+1);
  end;
