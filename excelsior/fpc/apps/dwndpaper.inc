{ Decode the planar PCX used by dwnd. The original unpack maps source
  planes 0 and 1 to screen masks 8 and 7 respectively. }
function WindowPaper(const FileName: string): TBytes;
var raw,row,tile: TBytes;
    width,height,stride,planes,x,y,i,k,p,n,c: Integer;
  function field(at: Integer): Integer;
  begin Result:=raw[at]+256*raw[at+1] end;
  procedure check(ok: Boolean);
  begin
    if not ok then raise Exception.Create('Invalid 1-bit planar PCX wallpaper: '+FileName)
  end;
  function take: Byte;
  begin
    check(p<Length(raw)); Result:=raw[p]; Inc(p)
  end;
begin
  if FileName='' then begin
    { The archive has no PAPER.pcx. Provide a quiet stipple by default. }
    width:=8; height:=8; SetLength(tile,64);
    tile[0]:=8; tile[36]:=8
  end else begin
    with TFileStream.Create(FileName,fmOpenRead) do try
      check((Size>=128) and (Size<=1048576));
      SetLength(raw,Size); ReadBuffer(raw[0],Size)
    finally Free end;
    width:=field(8)-field(4)+1; height:=field(10)-field(6)+1;
    planes:=raw[65]; stride:=field(66);
    check((raw[0]=10) and (raw[2] in [0,1]) and (raw[3]=1) and
          (width>0) and (height>0) and (width<=512) and (height<=512) and
          (planes in [1,2,4]) and (stride*8>=width) and (stride<=512));
    SetLength(tile,width*height); SetLength(row,stride*planes);
    p:=128;
    for y:=0 to height-1 do begin
      i:=0;
      while i<Length(row) do begin
        c:=take; n:=1;
        if (raw[2]=1) and (c>=$C0) then begin n:=c and 63; c:=take end;
        check((n>0) and (i+n<=Length(row)));
        FillChar(row[i],n,c); Inc(i,n)
      end;
      for x:=0 to width-1 do begin
        c:=0;
        for k:=0 to planes-1 do
          if row[stride*k+x div 8] and ($80 shr (x mod 8))<>0 then c:=c or (1 shl k);
        if planes=2 then c:=(c and 1)*8+(c shr 1)*7;
        tile[y*width+x]:=c
      end
    end
  end;
  Result:=nil; SetLength(Result,4*360*60);
  for y:=0 to 359 do for x:=0 to 479 do begin
    c:=tile[(y mod height)*width+x mod width];
    for k:=0 to 3 do if c and (1 shl k)<>0 then begin
      i:=(k*360+y)*60+x div 8;
      Result[i]:=Result[i] or (1 shl (x mod 8))
    end
  end
end;
