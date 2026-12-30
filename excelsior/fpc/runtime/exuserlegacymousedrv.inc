procedure RunLegacy(var PC: Integer; const D: TDirectContext);
const Press: array[0..2] of Integer = (&215,&227,&226);
      Release: array[0..2] of Integer = (&225,&237,&236);
var Packet,Buttons,Changed,I,Key: Integer;
    Down: Boolean;
begin
  if not (PC in [1..4]) then D.Trap(1);
  if PC=3 then D.Service(devMouseClear,0,0)
  else begin
    { Share the pending event with native pedMouse. Polling, fetching and
      acknowledging are separate operations in the original driver. }
    Packet := D.Reserve(5);
    if D.Service(devMousePending,0,0)=0 then begin
      Buttons := D.Service(devMousePoll,Ord(PC=4)*20,Packet);
      if Buttons=-3 then begin D.Finish(); Exit end;
      Key := D.ReadWord(Packet+2);
      if Buttons>=0 then begin
        Changed := Buttons xor D.ReadWord(Packet+3);
        for I := 0 to 2 do
          if (Changed and (1 shl I))<>0 then begin
            Down := (Buttons and (1 shl I))<>0;
            if D.ReadWord(Packet+4)<>0 then begin
              if Down then Key := &266 else Key := &267;
            end else if Down then Key := Press[I] else Key := Release[I];
            Break;
          end;
      end else if (Buttons=-2) and (PC=4) then begin
        Key := D.Service(devReadChar,0,0);
        if Key=0 then D.Service(devMouseSave,Key,1);
      end;
      D.Service(devMouseSave,Key,0);
    end;
    if PC=2 then begin
      D.Service(devMouseGet,Packet,0);
      D.WriteWord(D.Argument(),D.ReadWord(Packet+2));
      D.WriteWord(D.Argument(),D.ReadWord(Packet+1));
      D.WriteWord(D.Argument(),D.ReadWord(Packet));
    end;
  end;
  D.ReturnFrame();
end;
