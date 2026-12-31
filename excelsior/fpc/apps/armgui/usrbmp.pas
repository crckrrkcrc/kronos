program UsrBmp;
{$mode objfpc}{$H+}{$B-}{$J-}{$codepage utf8}
uses ExArmCopy, StdIO, tskArgs, BIO, UsrFileIO;

{$I usrpcbfile.inc}

procedure Run;
var
  Stem,Filter: PAnsiChar;
  Path,Target: TBoardPath;
  Width,Height,Stride,Bottom,Top,Origin,Plane,Words: Integer;
  Assembly,Connections: Boolean;
  Raster: array[0..16383] of Cardinal;
  Font: array[0..255,0..11] of Byte;
  {$define PlotBoard}
  {$I usrpcbmodel.inc}
  {$I usrpcbnodes.inc}
  {$I usrpcbdraw.inc}
  {$I usrpcbpath.inc}
  {$I usrpcbstream.inc}
  {$I usrpcbraster.inc}
  {$I usrpcbassembly.inc}

  function Selected(Name: PAnsiChar): Boolean;
  var I,J,Star,Retry: Integer;
  begin
    I:=0; J:=0; Star:=-1; Retry:=0;
    while (I<16) and (Name[I]<>#0) do begin
      if Filter[J]='*' then begin Star:=J; Retry:=I; Inc(J) end
      else if (Filter[J]='?') or (Filter[J]=Name[I]) then begin Inc(I); Inc(J) end
      else if Star>=0 then begin Inc(Retry); I:=Retry; J:=Star+1 end
      else Exit(False)
    end;
    while Filter[J]='*' do Inc(J);
    Result:=Filter[J]=#0
  end;

  procedure Paint;
  var I,J,Id,B: Integer; S: TTrace;
  begin
    for I:=0 to W[Obj[0]+1]-1 do begin
      Id:=RootItem(I);
      if Id=-1 then Continue;
      if Assembly then begin
        if ModelTag(Id)=ChipTag then DrawChip(Id);
        Continue
      end;
      if ModelTag(Id)<>SignalTag then Continue;
      {$ifdef PED_CDS}
      if Connections then begin DrawConnections(Id); Continue end;
      {$endif}
      if not Selected(NodeName(Id)) then Continue;
      if Bottom=Origin then begin Field(NodeName(Id)); Text(#13#13#27'[K') end;
      B:=TrackOf(Id);
      if B=0 then Continue;
      for J:=0 to W[B+2]-1 do begin
        DecodeSegment(B+3+J*3,S);
        {$ifdef PED_CDS}
        if S.Layers and (1 shl Plane)<>0 then Copper(S)
        {$else}
        Plane:=S.Layers-1;
        if Plane in [0..2] then Copper(S)
        {$endif}
      end
    end;
    if Assembly then Frame
  end;

  procedure Bitmap;
  var I,J,Pass,Stop,Half,Root,Rows: Integer;
      C: Cardinal;
  begin
    Root:=ObjectOf(0,TypeTag);
    if (W[Root+5]<0) or (W[Root+5]>131071) or
       (W[Root+6]<0) or (W[Root+6]>131071) then Bad;
    Width:=W[Root+5] div 4; Height:=W[Root+6] div 4;
    if Assembly then begin
      if ReadWords('FONT.fnt',@Font,SizeOf(Font) div 4)<>SizeOf(Font) div 4 then Bad;
      Inc(Width); Inc(Height)
    end
    {$ifndef PED_CDS}
    else begin Width:=(W[Root+5]+2) div 4; Height:=(W[Root+6]+2) div 4 end
    {$endif};
    if (Width=0) or (Height=0) then Bad;
    Stride:=(Width+31) shr 5;
    Rows:=1;
    while ((Rows*2+1)*Stride<=Length(Raster)) do Rows:=Rows*2;
    Half:=(Height+1) div 2;
    Words:=Stride*Height;
    {$ifdef PED_CDS}
    Words:=Width*Height div 32+1;
    {$endif}
    if Words>4193280 then Limit;
    FilenameFromRoot(Root,'.bmp',Target);
    BeginFile(@Target,4096+Words*4);
    EmitWord(Words); EmitWord(Words shr 16);
    for I:=1 to 4 do EmitByte(0);
    EmitWord(Width-1); EmitWord(0);
    EmitWord(0); EmitWord(0); EmitWord(Height-1); EmitWord(0);
    while ByteCount<4096 do EmitByte(0);
    Origin:=0; Bottom:=0; Stop:=Height; Pass:=0;
    {$ifndef PED_CDS}
    if not Assembly then begin Text('Wsz '); Number(Words); Text(#10); Stop:=Half end;
    {$endif}
    C:=0; J:=0;
    repeat
      if Bottom=Origin then begin
        {$ifndef PED_CDS}
        if not Assembly then begin Text('pass '); Number(Pass); Text(#10) end;
        {$endif}
      end;
      Top:=Bottom+Rows;
      if Top>Stop then Top:=Stop;
      for I:=0 to (Top-Bottom+1)*Stride-1 do Raster[I]:=0;
      Plane:=2;
      {$ifdef PED_CDS}
      if not (Assembly or Connections) then begin Plane:=0; Paint; Plane:=1 end;
      {$endif}
      Paint;
      {$ifdef PED_CDS}
      for I:=0 to Top-Bottom-1 do begin
        for J:=0 to Width-1 do begin
          C:=C or (((Raster[I*Stride+J shr 5] shr (J and 31)) and 1) shl ((I*Width+J+Bottom*Width) and 31));
          if (I*Width+J+Bottom*Width) and 31=31 then begin
            EmitWord(C); EmitWord(C shr 16); C:=0
          end
        end
      end;
      {$else}
      for I:=0 to (Top-Bottom)*Stride-1 do begin
        EmitWord(Raster[I]); EmitWord(Raster[I] shr 16)
      end;
      {$endif}
      Bottom:=Top;
      if (Bottom=Stop) and (Stop<Height) then begin
        Origin:=Bottom; Stop:=Height; Inc(Pass)
      end
    until Bottom>=Height;
    {$ifdef PED_CDS}
    EmitWord(C); EmitWord(C shr 16);
    {$else}
    if Assembly then begin Text('WindowN '); Number(Height-1); Text(#10) end;
    {$endif}
    EndFile
  end;

  procedure Portable;
  var Bounds: array[0..4] of LongInt;
      FirstWord,LastWord: Integer;
      Header: array[0..30] of AnsiChar;
      N,Size,BitPos,X,Y,I,K,Pitch,Index: Integer;
      V: Byte;
    procedure Decimal(A: Integer; Delimiter: AnsiChar);
    var First,Last: Integer; T: AnsiChar;
    begin
      First:=N;
      repeat
        Header[N]:=Chr(48+A-A div 10*10); Inc(N); A:=A div 10
      until A=0;
      Last:=N-1;
      while First<Last do begin
        T:=Header[First]; Header[First]:=Header[Last]; Header[Last]:=T;
        Inc(First); Dec(Last)
      end;
      Header[N]:=Delimiter; Inc(N); Header[N]:=#0
    end;
  begin
    PathOf(Stem,'.bmp',Path);
    Size:=UsrFileIO.FileSize(@Path,16777216);
    if Size<4096 then Bad;
    ReadAt(@Path,0,@Bounds,SizeOf(Bounds));
    Width:=Bounds[2]-Bounds[1]+1; Height:=Bounds[4]-Bounds[3]+1;
    if (Width<1) or (Height<1) or (Width>32768) or (Height>32768) or
       (Bounds[0]<>(Size-4096) div 4) then Bad;
    Pitch:=((Width+31) shr 5)*32;
    if Bounds[0]<>Pitch div 32*Height then begin
      if Bounds[0]<>Width*Height div 32+1 then Bad;
      Pitch:=Width
    end;
    PathOf(Stem,'.pbm',Target);
    N:=0; Decimal(Width,' '); Decimal(Height,#10);
    BeginFile(@Target,3+N+((Width+7) div 8)*Height);
    EmitString('P4'#10); EmitString(@Header);
    FirstWord:=0; LastWord:=0;
    for Y:=Height-1 downto 0 do begin
      BitPos:=Y*Pitch;
      K:=((BitPos and 31)+Width+31) shr 5;
      if ((BitPos shr 5)<FirstWord) or ((BitPos shr 5)+K>LastWord) then begin
        LastWord:=(BitPos shr 5)+K;
        FirstWord:=LastWord-Length(Raster);
        if FirstWord<0 then FirstWord:=0;
        I:=FirstWord;
        while I<LastWord do begin
          Index:=LastWord-I;
          if Index>1024 then Index:=1024;
          ReadAt(@Path,4096+I*4,@Raster[I-FirstWord],Index*4);
          Inc(I,Index)
        end
      end;
      V:=0;
      for X:=0 to Width-1 do begin
        Index:=(BitPos and 31)+X;
        if Odd(Raster[(BitPos shr 5)-FirstWord+(Index shr 5)] shr (Index and 31)) then V:=V or ($80 shr (X and 7));
        if (X and 7=7) or (X=Width-1) then begin EmitByte(V); V:=0 end
      end
    end;
    EndFile; Text(@Target); Text(#10)
  end;

begin
  if (tskArgs.WordCount=0) or tskArgs.HasFlag('-','h') then begin
    Text('bmp <model name> -p  печать отрисованного файла.'#10'bmp <model name> -c  отрисовка оотсутствующих связей.'#10'bmp <model name> -d  отрисовка сборочного чертежа.'#10'bmp <model name>     отрисовка метализации.'#10'bmp <model name> <signal> отрисовка метализации сигнала.'#10);
    Exit
  end;
  Stem:=tskArgs.WordAt(0);
  if tskArgs.HasFlag('-','p') then begin Portable; Exit end;
  LoadArtwork(Stem);
  Connections:=tskArgs.HasFlag('-','c');
  {$ifndef PED_CDS}
  if Connections then Exit;
  {$endif}
  Assembly:=not Connections and tskArgs.HasFlag('-','d');
  if tskArgs.WordCount>1 then Filter:=tskArgs.WordAt(1) else Filter:='*';
  Bitmap
end;

begin
  Run
end.
