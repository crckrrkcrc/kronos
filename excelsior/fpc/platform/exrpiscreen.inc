{ scr0 writes rows of tightly packed ARGB32 pixels. Ofs is a linear pixel
  index and Pos is the row width in pixels. No guest address is dereferenced. }
const
  FillArea = K_CONTROL or $7E00;
  SetConsole = K_CONTROL or $7F00;
type
  TFill = record
    Height: Integer;
    Ink: Cardinal;
  end;

procedure TRpiDrivers.ScreenIO(var R: TXDRequest; var Data: array of Byte);
var X,Y,H: Integer; Fill: TFill;
begin
  case R.Op of
    rqNop: ;
    rqGetSpec: begin
      R.DMode:=xdReady;
      R.DSecs:=DisplayWidth;
      R.SSC:=DisplayHeight;
      R.SecSize:=SizeOf(Cardinal);
    end;
    SetConsole: begin
      if (R.Ofs<0) or (R.Ofs>1) or (R.Len<>0) then R.Res:=K_bad_parm
      else ShowConsole(R.Ofs<>0);
    end;
    rqWrite,FillArea: begin
      if (R.Ofs<0) or (R.Ofs>=DisplayWidth*DisplayHeight) or
         (R.Pos<=0) or (R.Pos>DisplayWidth) or (R.Len<=0) or (R.Len>Length(Data)) then begin
        R.Res:=K_bad_parm;
        Exit;
      end;
      X:=R.Ofs mod DisplayWidth;
      Y:=R.Ofs div DisplayWidth;
      if X>DisplayWidth-R.Pos then begin R.Res:=K_bad_parm; Exit end;
      if R.Op=FillArea then begin
        if R.Len<>SizeOf(Fill) then begin R.Res:=K_bad_parm; Exit end;
        Move(Data[0],Fill,SizeOf(Fill));
        H:=Fill.Height;
      end else begin
        if R.Len mod (R.Pos*4)<>0 then begin R.Res:=K_bad_parm; Exit end;
        H:=R.Len div (R.Pos*4);
      end;
      if (H<1) or (H>DisplayHeight-Y) then begin R.Res:=K_bad_parm; Exit end;
      if R.Op=FillArea then FillRect(X,Y,R.Pos,H,Fill.Ink)
      else PutRect(X,Y,R.Pos,H,@Data[0],R.Pos);
    end;
    else R.Res:=K_inv_op;
  end;
end;

function Rectangle(X,Y,W,H: Integer; Op,Size: Integer): TXDRequest;
begin
  if (W<=0) or (H<=0) or (W>DisplayWidth) or (H>DisplayHeight) or
     (X<0) or (Y<0) or (X>DisplayWidth-W) or (Y>DisplayHeight-H) then
    raise ERangeError.Create('Invalid scr0 rectangle');
  Result:=Default(TXDRequest);
  Result.Op:=Op;
  Result.Ofs:=Y*DisplayWidth+X;
  Result.Pos:=W;
  Result.Len:=Size;
end;

procedure ScreenFill(X,Y,W,H: Integer; Ink: Cardinal);
var R: TXDRequest; Fill: TFill; Buf: array[0..SizeOf(Fill)-1] of Byte absolute Fill;
begin
  if Active=nil then begin FillRect(X,Y,W,H,Ink); Exit end;
  R:=Rectangle(X,Y,W,H,FillArea,SizeOf(Fill));
  Fill.Height:=H;
  Fill.Ink:=Ink;
  Check(PortIO(screen,R,Buf),'scr0');
end;

procedure ScreenPut(X,Y,W,H: Integer; Source: Pointer);
var R: TXDRequest;
begin
  if Active=nil then begin PutRect(X,Y,W,H,Source,W); Exit end;
  R:=Rectangle(X,Y,W,H,rqWrite,0);
  R.Len:=W*H*SizeOf(Cardinal);
  if (Source=nil) or (PtrUInt(Source)>High(PtrUInt)-Cardinal(R.Len-1)) then
    raise ERangeError.Create('Invalid scr0 source');
  Check(PortIO(screen,R,Slice(PByteArray(Source)^,R.Len)),'scr0');
end;

procedure ScreenConsole(Visible: Boolean);
var R: TXDRequest; Empty: TBytes;
begin
  if Active=nil then begin ShowConsole(Visible); Exit end;
  R:=Default(TXDRequest);
  R.Op:=SetConsole;
  R.Ofs:=Ord(Visible);
  Empty:=nil;
  Check(PortIO(screen,R,Empty),'scr0');
end;
