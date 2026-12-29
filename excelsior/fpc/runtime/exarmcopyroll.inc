  function IsDevice(Path: PAnsiChar): Boolean;
  begin
    Result := (Path[0]='/') and (Path[1]='d') and (Path[2]='e') and
              (Path[3]='v') and (Path[4]='/')
  end;

  { Stream small windows through the private buffers. The first output
    pass checks all the necessary devices before writing any of them. }
  procedure MediaCopy(Roll,Verify: Boolean);
  const Header = 2048;
        Payload = 4096;
        Magic: array[0..7] of AnsiChar = ('c','p','R','v','0','.','0',#0);
  var FilePath,Devices: PAnsiChar;
      Device: TPath;
      LabelName: array[0..31] of Byte;
      Buffer: array[0..copyChunk-1] of Byte;
      Pass,Index,Pos,Part,Amount,Total,Capacity: Integer;
      Outward: Boolean;

    procedure Block(Operation,Kind,Offset,Count: Integer);
    begin
      R.Data := @Buffer;
      R.Offset := Offset;
      R.Count := Count;
      Service(Operation,nil,Kind)
    end;

    procedure TransferPart(From,Dest,Count: Integer);
    var Step: Integer;
    begin
      while Count>0 do begin
        Step := Count;
        if Step>copyChunk then Step := copyChunk;
        Block(cmRead,Ord(not Outward),From,Step);
        Block(cmWrite,Ord(Outward),Dest,Step);
        Inc(From,Step);
        Inc(Dest,Step);
        Dec(Count,Step);
        osKernel.Yield
      end
    end;

    procedure HeaderOut;
    var J: Integer;
    begin
      for J:=0 to 7 do Buffer[J] := Ord(Magic[J]);
      for J:=0 to 31 do Buffer[8+J] := LabelName[J];
      PLongInt(@Buffer[40])^ := Index;
      PLongInt(@Buffer[44])^ := Pos;
      PLongInt(@Buffer[48])^ := Amount;
      PLongInt(@Buffer[52])^ := Total;
      Block(cmWrite,1,Header,56)
    end;

    procedure HeaderIn;
    var J,Size: Integer;
    begin
      Block(cmRead,1,Header,56);
      for J:=0 to 7 do if Buffer[J]<>Ord(Magic[J]) then Check(copyBadFS,@Device);
      Size := PLongInt(@Buffer[52])^;
      if Index=0 then begin
        for J:=0 to 31 do LabelName[J] := Buffer[8+J];
        Total := Size
      end;
      if LabelName[0]=0 then Check(copyBadParam,@Device);
      for J:=0 to 31 do begin
        if LabelName[J]<>Buffer[8+J] then Check(copyBadParam,@Device);
        if LabelName[J]=0 then Break
      end;
      Amount := PLongInt(@Buffer[48])^;
      if (Total<0) or (Total>copyMaxBytes) or (Size<>Total) or
         (PLongInt(@Buffer[40])^<>Index) or (PLongInt(@Buffer[44])^<>Pos) or
         (Amount<0) or (Amount>Capacity-Payload) or (Amount>Total-Pos) or
         ((Total>0) and (Amount=0)) then Check(copyBadParam,@Device)
    end;

    function DeviceAt(Start: Integer): Integer;
    begin
      Result := Start;
      while (Devices[Result]<>#0) and (Devices[Result]<>',') do begin
        if Result-Start>=High(Device) then Check(copyTooLarge,'device name');
        Device[Result-Start] := Devices[Result];
        Inc(Result)
      end;
      Device[Result-Start] := #0;
      if Devices[Result]=#0 then Result := -1 else Inc(Result)
    end;

    procedure Validate;
    var A,B,J,N: Integer;
    begin
      A := 0;
      repeat
        N := DeviceAt(A);
        if (N>=0) and not Roll then Check(copyBadParam,FilePath);
        if not IsDevice(@Device) then Check(copyBadName,@Device);
        B := 0;
        while B<A do begin
          J := 0;
          while (Device[J]<>#0) and (Device[J]=Devices[B+J]) do Inc(J);
          if (Device[J]=#0) and (Devices[B+J]=',') then Check(copyDuplicate,@Device);
          while Devices[B]<>',' do Inc(B);
          Inc(B)
        end;
        A := N
      until A<0
    end;

  var J,L: Integer;
  begin
    if tskArgs.WordCount<>2 then Check(copyBadParam,'expected FILE /dev/NAME or /dev/NAME FILE');
    Outward := IsDevice(tskArgs.WordAt(1));
    FilePath := tskArgs.WordAt(Ord(not Outward));
    Devices := tskArgs.WordAt(Ord(Outward));
    if IsDevice(FilePath) then Check(copyBadParam,FilePath);
    Validate;
    if Outward then begin
      Service(cmBasename,FilePath);
      L := Size(R.Target);
      if (L=0) or (L>32) then Check(copyBadName,FilePath);
      for J:=0 to 31 do if J<L then LabelName[J] := Ord(R.Target[J]) else LabelName[J] := 0;
      Service(cmOpen,FilePath);
      Total := R.Size
    end
    else begin
      Service(cmCanCreate,FilePath);
      Total := 0
    end;
    for Pass:=0 to Ord(Outward) do begin
      Index := 0;
      Pos := 0;
      Part := 0;
      repeat
        Part := DeviceAt(Part);
        if Outward then Service(cmPrepare,@Device) else Service(cmReadDevice,@Device);
        Capacity := R.Size;
        if Roll and (Capacity<=Payload) then Check(copyBadParam,@Device);
        if Outward then begin
          Amount := Total-Pos;
          if Roll then begin
            if Amount>Capacity-Payload then Amount := Capacity-Payload
          end
          else if Total>Capacity then Check(copyNoSpace,@Device);
          if Pass=1 then begin
            if Roll then HeaderOut;
            TransferPart(Pos,Ord(Roll)*Payload,Amount);
            Service(cmWriteDevice);
            if Verify then Service(cmVerify,nil,1)
          end
        end
        else begin
          if Roll then HeaderIn
          else begin Total := Capacity; Amount := Capacity end;
          if Index=0 then begin
            if Total>copyMaxBytes then Check(copyTooLarge,FilePath);
            Service(cmResize,nil,Total)
          end;
          TransferPart(Ord(Roll)*Payload,Pos,Amount)
        end;
        Inc(Index);
        Inc(Pos,Amount)
      until (Pos=Total) or (Part<0);
      if Pos<>Total then begin
        if Outward then Check(copyNoSpace,@Device) else Check(copyNoData,@Device)
      end
    end;
    if not Outward then begin
      Service(cmCreate);
      if Verify then Service(cmVerify,nil,0)
    end;
    Service(cmClose)
  end;
