const PortSpecial = osFiles.spec;

{ The static interpreter supplies a word index in its own memory. Translated
  Pascal supplies an ADDRESS cell. Neither address belongs in TXDRequest.Buf. }
function TTaskImports.PortRequest(I: Integer; Request: TCell; var Memory: array of LongInt; Stream: Boolean): Cardinal;
var R: TXDRequest;
    SpecWords: array[0..13] of LongInt absolute R;
    Data: TBytes;
    Address: TCell;
    Offset,Size,J,Base: Integer;
    Start: Int64;
    Submitted: Boolean;
    Report: ICell;
    WordValue: LongInt;

  function Dispatch: Cardinal;
  var WordIndex: Integer;
  begin
    if RpiFiles=nil then Exit(K_not_ready);
    if Stream then begin
      if (R.Ofs<0) or (R.Pos<0) or (R.Len<0) then Exit(K_bad_parm);
      if R.Len>MaxFileBytes then Exit(K_too_large);
    end;
    Result := RpiRequestBuffer(Devices[I].Name,R,Offset,Size);
    if Result<>K_ok then Exit;
    if (Size<0) or (Offset<0) or (Size>MaxFileBytes) then Exit(K_bad_parm);
    if Size>0 then begin
      if Length(Memory)>0 then begin
        if (Address.N<=0) or (Address.N>=Length(Memory)) then Exit(K_bad_parm);
        Start := Int64(Address.N)*4+Offset;
        if Start+Size>Int64(Length(Memory))*4 then Exit(K_bad_parm);
        Base := Start div 4;
      end else if not Address.AddressRange(Offset,Size) then begin
        { CPD.read supplies ADR of a three-word record. Even a short CHAR
          array accepts a zero-byte range and must never be dereferenced. }
        if (Devices[I].Name<>'mou0') or (R.Op<>rqRead) or (R.Len<>-1) or
           (Size<>12) or (Address.N<>0) or not Address.HasTarget or
           Address.AddressRange(0,0) then Exit(K_bad_parm);
        Report := Address.Deref;
        if (Report.V.Kind='ARRAY') or (Report.V.Count<>3) or (Report.V.Item(0).V.Kind<>'INTEGER') or
           (Report.V.Item(1).V.Kind<>'INTEGER') or (Report.V.Item(2).V.Kind<>'BITSET') then
          Exit(K_bad_parm);
      end;
      SetLength(Data,Size);
      if R.Op=rqWrite then begin
        if Length(Memory)>0 then System.Move(PByte(@Memory[Base])[Start mod 4],Data[0],Size)
        else Address.TransferBytes(Offset,Data,Size,False);
      end;
    end;
    Submitted := True;
    Result := RpiFiles.doio(Devices[I].Port,R,Data);
    if (Result=K_ok) and (R.Op=rqRead) then begin
      { mou0 uses len=-1 for one three-word report. }
      if R.Len>=0 then begin
        if R.Len>Size then Exit(K_io_error);
        Size := R.Len;
      end else if R.Len<>-1 then Exit(K_io_error);
      if Size=0 then Exit;
      if Length(Memory)>0 then System.Move(Data[0],PByte(@Memory[Base])[Start mod 4],Size)
      else if Report<>nil then begin
        if Size<>12 then Exit(K_io_error);
        for WordIndex := 0 to 2 do begin
          System.Move(Data[WordIndex*4],WordValue,4);
          Report.V.Item(WordIndex).V.N := WordValue;
        end;
      end else Address.TransferBytes(Offset,Data,Size,True);
    end;
  end;
begin
  if Request.Kind<>'defRequest.REQUEST' then Exit(K_bad_parm);
  R := Default(TXDRequest);
  R.Op := Request.Field('op').V.N;
  R.Ofs := Request.Field('ofs').V.N;
  R.Pos := Request.Field('pos').V.N;
  R.Len := Request.Field('len').V.N;
  Address := Request.Field('buf').V;
  Submitted := False;
  Result := Dispatch;
  if Stream and (Result<>K_ok) and not (Submitted and (Result=K_not_ready)) then R.Len := 0;
  Request.Field('drn').V.N := R.Drn;
  Request.Field('res').V.N := LongInt(Result);
  if (R.Op=rqGetSpec) and (Result=K_ok) then
    for J := 3 to 13 do Request.Item(J+4).V.N := SpecWords[J]
  else if R.Op<>rqGetSpec then Request.Field('len').V.N := R.Len;
end;

function IsGuestPort(Services: TImports; Handle: Integer): Boolean;
var H: TTaskImports; I: Integer;
begin
  H := Services as TTaskImports;
  I := H.DeviceIndex(Handle);
  Result := (I>=0) and (H.Devices[I].Port<>0);
end;

function GuestPortRequest(Services: TImports; Handle: Integer; const Request: ICell;
                          var Memory: array of LongInt; Stream: Boolean): Boolean;
var H: TTaskImports; I: Integer;
begin
  H := Services as TTaskImports;
  I := H.DeviceIndex(Handle);
  Result := (I>=0) and (H.Devices[I].Port<>0);
  if not Result then Exit;
  if Stream and ((H.Devices[I].Flags and PortSpecial)<>0) then begin
    Request.V.Field('res').V.N := K_unsuitable;
    Request.V.Field('len').V.N := 0;
    Exit;
  end;
  H.PortRequest(I,Request.V,Memory,Stream);
end;
