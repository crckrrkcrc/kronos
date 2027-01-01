program UsrD31G;
{$mode objfpc}{$H+}{$B-}{$J-}
uses StdIO, tskArgs, ExArmCopy, ExUserMath, BIO, UsrFileIO;

{$I usrmodel3d.inc}

procedure Compile;
type TName=array[0..15] of AnsiChar;
var
  M:TMesh;
  Page:array[0..1023] of LongInt;
  Path:TFilePath;
  N,Pos,EndPos,Line,Col,TokenValue,J:Integer;
  Ident:TName;
  Ch,Token:AnsiChar;

  procedure Error(Reason:PAnsiChar);
  begin
    WriteString('ERROR: syntax. At line='); Number(Line,3);
    WriteString(' col='); Number(Col,3);
    StdIO.Fail(' ***'#10,Reason)
  end;

  function Peek:AnsiChar;
  var Size:Integer;
  begin
    if Pos=N then Exit(#0);
    if Pos=EndPos then begin
      Size:=N-Pos;
      if Size>SizeOf(Page) then Size:=SizeOf(Page);
      ReadAt(@Path,Pos,@Page,Size);
      Inc(EndPos,Size)
    end;
    Result:=PAnsiChar(@Page)[Pos and (SizeOf(Page)-1)]
  end;

  procedure Next;
  begin
    Ch:=Peek;
    if Pos<N then Inc(Pos);
    Inc(Col);
    if Ch in [#10,#30] then begin Col:=0; Inc(Line) end
  end;

  procedure Scan;
  var
    I,Sign:Integer;
    V,R:Single;
    Val:TFloat32;
  begin
    repeat
      while Ch in [' ',#9,#10,#13,#30] do Next;
      if (Ch<>'-') or (Peek<>'-') then Break;
      repeat Next until Ch in [#0,#10,#13,#30]
    until False;
    if Ch in ['a'..'z','A'..'Z'] then begin
      I:=0;
      repeat
        if I=High(Ident) then Error('identifier too long');
        Ident[I]:=Ch; Inc(I); Next
      until not (Ch in ['a'..'z','A'..'Z','0'..'9']);
      Ident[I]:=#0; Token:='I'
    end else if Ch in ['0'..'9','-','+'] then begin
      Sign:=1;
      if Ch='-' then Sign:=-1;
      if Ch in ['+','-'] then Next;
      if not (Ch in ['0'..'9']) then Error('number expected');
      V:=0;
      while Ch in ['0'..'9'] do begin
        V:=V*10+(Ord(Ch)-48);
        if V>=1048576 then Error('coordinate out of range');
        Next
      end;
      if Ch='.' then begin
        Next; R:=0.1;
        while Ch in ['0'..'9'] do begin
          V:=V+R*(Ord(Ch)-48); R:=R*0.1; Next
        end
      end;
      Val.Number:=V*Scale3D;
      TokenValue:=Sign*TruncBits(Val.Bits); Token:='N'
    end else begin
      Token:=Ch; Next
    end
  end;

  function IsWord(Word:PAnsiChar):Boolean;
  var I:Integer;
  begin
    if Token<>'I' then Exit(False);
    I:=0;
    while (Ident[I]<>#0) and (Word[I]=Ident[I]) do Inc(I);
    Result:=Word[I]=Ident[I]
  end;

  function ReadPoint:Integer;
  var P:TPoint3;
      J:Integer;
  begin
    if Token<>'(' then Error('"(" expected');
    Scan;
    for J:=0 to 2 do begin
      if Token<>'N' then Error('coordinate expected');
      P[J]:=TokenValue; Scan
    end;
    if Token<>')' then Error('")" expected');
    Scan;
    P[3]:=1;
    for J:=0 to M.H.Tops-1 do
      if (M.Point[J,0]=P[0]) and (M.Point[J,1]=P[1]) and (M.Point[J,2]=P[2]) then Exit(J);
    if M.H.Tops=MaxTops then Error('too many vertices');
    Result:=M.H.Tops; Inc(M.H.Tops);
    M.Point[Result]:=P;
    M.Info[Result].Value:=-1;
    M.Info[Result].Head:=-1
  end;

  procedure AddCorner(C:Integer);
  var I,K:Integer;
      Link:PInteger;
  begin
    I:=ReadPoint;
    M.Face[M.H.Faces].Corner[C]:=I;
    Link:=@M.Info[I].Head;
    while Link^>=0 do begin
      K:=Link^;
      Link:=@M.Face[K shr 2].Link[K and 3]
    end;
    Link^:=M.H.Faces*4+C
  end;

  procedure Polygon;
  var Rect,IsLine:Boolean;
      K:Integer;
  begin
    Rect:=IsWord('RECT'); IsLine:=IsWord('LINE');
    if not (Rect or IsLine or IsWord('TRIA')) then Error('"TRIA" expected');
    if M.H.Faces+Ord(Rect)>=MaxFaces then Error('too many triangles');
    Scan;
    if Token<>'N' then Error('"color" expected');
    with M.Face[M.H.Faces] do begin
      Colour:=TokenValue div Scale3D; Scan;
      Intensity:=0; Kind:=-1; Next:=-1; Ref:=-1;
      for K:=0 to 2 do begin Link[K]:=-1; Normal[K]:=0 end;
      AddCorner(0); AddCorner(1);
      if IsLine then begin Corner[2]:=Corner[1]; Normal[2]:=1 end
      else AddCorner(2)
    end;
    Inc(M.H.Faces);
    if Rect then begin
      M.Face[M.H.Faces]:=M.Face[M.H.Faces-1];
      AddCorner(1); Inc(M.H.Faces)
    end
  end;

  procedure Centre;
  var I,J:Integer;
      Base:LongInt;
  begin
    for J:=0 to 2 do begin
      Base:=M.Point[0,J]; M.H.Box[J]:=Base;
      for I:=1 to M.H.Tops-1 do begin
        if M.Point[I,J]<Base then Base:=M.Point[I,J];
        if M.Point[I,J]>M.H.Box[J] then M.H.Box[J]:=M.Point[I,J]
      end;
      Dec(M.H.Box[J],Base); M.H.Centre[J]:=M.H.Box[J] div 2;
      for I:=0 to M.H.Tops-1 do Dec(M.Point[I,J],Base+M.H.Centre[J])
    end
  end;

  procedure WriteObject;
  const NilMX=$7FFFFF80;
  var R:TCopyRequest;
      Dest:TFilePath;
      Count,F,I,Link:Integer;

    procedure Append(Data:Pointer; Bytes:Integer);
    begin
      R.Data:=Data;
      while Bytes>0 do begin
        R.Count:=Bytes;
        if R.Count>copyChunk then R.Count:=copyChunk;
        BIO.CopyOp(cmWrite,0,@R);
        Inc(R.Offset,R.Count); Inc(R.Data,R.Count); Dec(Bytes,R.Count)
      end
    end;

  begin
    WithSuffix(@M.Title,'.objg1',Dest);
    WriteString('STATISTICS:'#10'  Object "'); WriteString(@M.Title);
    WriteString('" triangles='); Number(M.H.Faces); WriteString(' tops=');
    Number(M.H.Tops); WriteString(#10);
    if tskArgs.HasFlag('+','v') then
      for I:=0 to M.H.Tops-1 do begin
        WriteString('*******'#10); Link:=M.Info[I].Head;
        while Link<>-1 do begin
          WriteString('tri='); Number(Link shr 2); WriteString(' top=');
          Number(Link and 3); WriteString(' list='); Number(Link); WriteString(#10);
          Link:=M.Face[Link shr 2].Link[Link and 3]
        end
      end;
    M.H.NullName:=NilMX;
    M.H.Scale:=Low(Integer); M.H.Box[3]:=Low(Integer); M.H.Centre[3]:=1;
    F:=(M.H.Faces+7) and not 7;
    for I:=0 to 4 do begin
      M.H.Descriptor[I,0]:=NilMX;
      M.H.Descriptor[I,1]:=M.H.Tops-1
    end;
    M.H.Descriptor[0,1]:=F-1;
    M.H.Descriptor[4,1]:=-1;
    for I:=M.H.Faces to F-1 do for Link:=0 to 13 do PInteger(@M.Face[I])[Link]:=0;
    Count:=(M.H.NameHigh+4) and not 3;
    R.Source:=@Dest;
    BIO.CopyOp(cmBeginReplace,SizeOf(TModelHeader)+Count+F*SizeOf(TPolygon)+36*M.H.Tops,@R);
    R.Offset:=0;
    Append(@M.H,SizeOf(M.H)); Append(@M.Title,Count);
    Append(@M.Face,F*SizeOf(TPolygon));
    Append(@M.Point,M.H.Tops*SizeOf(TPoint3));
    Append(@M.Info,M.H.Tops*SizeOf(TVertexInfo));
    Append(@M.Normal,M.H.Tops*SizeOf(TVector));
    BIO.CopyOp(cmCommitReplace,0,@R)
  end;

begin
  if tskArgs.WordCount=0 then Exit;
  WithSuffix(tskArgs.WordAt(0),'.3db',Path);
  N:=UsrFileIO.FileSize(@Path);
  if N=0 then StdIO.Fail('empty file ',@Path);
  Line:=0; Col:=0; Pos:=0; EndPos:=0;
  Next; Scan;
  while IsWord('OBJECT') do begin
    Scan;
    if Token<>'I' then Error('ident expected');
    M.H.NameHigh:=0;
    while Ident[M.H.NameHigh]<>#0 do Inc(M.H.NameHigh);
    for J:=0 to High(M.Title) do M.Title[J]:=#$FF;
    for J:=0 to M.H.NameHigh do M.Title[J]:=Ident[J];
    M.H.Faces:=0; M.H.Tops:=0;
    Scan;
    while not IsWord('END') do Polygon;
    if M.H.Faces=0 then Error('empty object');
    Scan;
    if not IsWord(@M.Title) then Error('object name mismatch');
    Scan;
    Centre;
    MakeNormals(M);
    WriteObject
  end;
  if Token<>'.' then Error('"." or "OBJECT" expected')
end;

begin
  Compile
end.