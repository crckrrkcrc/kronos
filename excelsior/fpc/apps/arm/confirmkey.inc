  { Cursor and function keys end in letters that can approve an operation.
    Consume each CSI or SS3 sequence before accepting a single-byte answer. }
  function ConfirmationKey: Integer;
  var Key: Integer;
      Intermediate,CSI: Boolean;

    function ReadByte: Integer;
    begin
      Result := Api.CopyOp(Api.Context,cmReadKey,1,nil);
      if Result<=0 then Api.CopyOp(Api.Context,cmStop,0,nil)
    end;

  begin
    repeat
      Key := ReadByte;
      case Key of
        27: begin
          Key := ReadByte;
          if not (Key in [Ord('['),Ord('O')]) then Api.CopyOp(Api.Context,cmStop,0,nil);
          CSI := Key=Ord('[')
        end;
        $8F,$9B: CSI := Key=$9B;
        else Exit(Key)
      end;
      Key := ReadByte;
      { Linux console F1..F5 use CSI [ A through CSI [ E. }
      if CSI and (Key=Ord('[')) then begin
        if not (ReadByte in [Ord('A')..Ord('E')]) then Api.CopyOp(Api.Context,cmStop,0,nil);
        Continue
      end;
      Intermediate := False;
      repeat
        case Key of
          $30..$3F: if Intermediate then Api.CopyOp(Api.Context,cmStop,0,nil);
          $20..$2F: Intermediate := True;
          $40..$7E: Break;
          else Api.CopyOp(Api.Context,cmStop,0,nil)
        end;
        Key := ReadByte
      until False
    until False
  end;
