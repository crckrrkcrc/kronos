{ Shared by txc and unpkr. The kernel holds a private destination until
  cmCreate. cmTryRead opens the source by name independently of that buffer. }
procedure Text(S: PAnsiChar);
begin
  Api.Write(Api.Context,S,-1)
end;

function Service(Op: Integer; Value: Integer=0): Integer;
begin
  Result := Api.CopyOp(Api.Context,Op,Value,@Request)
end;

procedure IOFailure(Path,Detail: PAnsiChar; Code: Cardinal);
type TMessage = array[0..8191] of AnsiChar;
var Prefix,Suffix: TMessage;

  procedure Quote(var Dest: TMessage; Before,Name,After: PAnsiChar);
  var I: Integer;

    procedure Append(S: PAnsiChar);
    begin
      while (S^<>#0) and (I<High(Dest)) do begin
        Dest[I] := S^;
        Inc(I); Inc(S)
      end
    end;

  begin
    I := 0;
    Append(Before); Append(Name); Append(After);
    Dest[I] := #0
  end;

begin
  if Archive then begin
    Quote(Prefix,#10'"',Path,'" ');
    Quote(Suffix,' "',Detail,'"')
  end else begin
    Quote(Prefix,'"',Path,'": ');
    Suffix[0] := #0
  end;
  Request.Source := @Prefix;
  Request.Target := @Suffix;
  Service(cmFileError,LongInt(Code));
  Service(cmStop,Ord(not Archive))
end;

procedure ReadBlock(Offset,Count: Integer; Data: Pointer);
var Got: Integer;
begin
  Request.Source := Input;
  Request.Offset := Offset;
  Request.Count := Count;
  Request.Data := Data;
  Got := Service(cmTryRead);
  if Got<0 then IOFailure(Input,Output,Cardinal(Request.Mode));
  if Got<>Count then IOFailure(Input,Output,copyNoData)
end;

procedure WriteBlock(Offset,Count: Integer; Data: Pointer);
begin
  Request.Offset := Offset;
  Request.Count := Count;
  Request.Data := Data;
  Service(cmWrite)
end;

procedure Prepare;
var Code: Integer;
begin
  Request.Source := Input;
  Code := Service(cmStat);
  if Code<>0 then IOFailure(Input,Input,Cardinal(Code));
  InputSize := Request.Size;
  if (InputSize<0) or (InputSize>copyMaxBytes) then IOFailure(Input,Input,copyTooLarge);
  { Check read access even when the file is empty. }
  Request.Data := @Buffer;
  Request.Offset := 0;
  Request.Count := 1;
  if Service(cmTryRead)<0 then IOFailure(Input,Input,Cardinal(Request.Mode));
  Request.Source := Output;
  Code := Service(cmTryCreate);
  if Code<>0 then IOFailure(Output,Output,Cardinal(Code));
  if Request.Directory then IOFailure(Input,Output,$89)
end;
