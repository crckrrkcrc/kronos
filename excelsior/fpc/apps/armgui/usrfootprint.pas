unit UsrFootprint;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
uses ExArmApi;

type
  TLayout = (SingleRow,DoubleRow,Matrix,Planar,GridConnector,Plan18);
  TPad = record
    Size,Drill: LongInt;
  end;
  TPackage = record
    Layout: TLayout;
    Pins,Pitch,Width,Height: LongInt;
    WithPad: Boolean;
    Tool: TPad;
  end;

procedure SavePackage(const Api: TArmApi; Name: PAnsiChar; const Spec: TPackage);

implementation
uses ExArmCopy;

{ The two early libraries tie their pins in drawing order. ExternalPins
  always indexes by pin number, All by the order of object creation. }
function PinNumber(Layout: TLayout; Index: Integer): Integer;
begin
  case Layout of
    GridConnector: begin
      Result:=Index div 3;
      Inc(Result,(Index-Result*3)*32)
    end;
    Plan18: if Index>=9 then Result:=26-Index else Result:=Index;
  else Result:=Index end
end;

function PinIndex(Layout: TLayout; Number: Integer): Integer;
begin
  if Layout=GridConnector then Result:=(Number and 31)*3+Number shr 5
  else Result:=PinNumber(Layout,Number)
end;

procedure Location(const Spec: TPackage; Number: Integer; out X,Y: Integer);
var I: Integer;
begin
  case Spec.Layout of
    SingleRow: begin X:=Number*Spec.Pitch; Y:=0 end;
    DoubleRow,Planar,Plan18: begin
      if Number<Spec.Pins div 2 then begin I:=Number; Y:=0 end
      else begin I:=Spec.Pins-1-Number; Y:=Spec.Pitch end;
      if Spec.Layout=DoubleRow then X:=I*96
      else begin
        X:=I*48;
        if Spec.Layout=Planar then begin
          if Number<Spec.Pins div 2 then Y:=(1-(Number and 1))*96
          else Dec(Y,(Number and 1)*96)
        end else if Odd(I) then begin
          if Number<9 then Y:=144 else Dec(Y,144)
        end
      end
    end;
    Matrix,GridConnector: begin
      X:=(Number and 31)*96;
      Y:=(Number shr 5)*96;
      if Spec.Layout=Matrix then Y:=Spec.Height-Y
    end
  end
end;

{ Format 22, as in TFootprints.WriteModel. A generated model is a tree of
  pins with a back reference to the root and optionally one round pad per
  pin. Its offsets can be calculated before writing the first block. }
procedure SavePackage(const Api: TArmApi; Name: PAnsiChar; const Spec: TPackage);
const
  ChipType=4;
  ExternalPin=2;
  Conductor=5;
  NamedWords=15;
  PadWords=6;
  PadStyle=$3007;  { layers 0 and 1, fixed round via, sorted endpoints }
var
  Block: array[0..copyChunk div 4-1] of LongInt;
  Request: TCopyRequest;
  Path: array[0..19] of AnsiChar;
  LengthAll,LengthPins,Objects,Stride,Root,FileBytes,Used: Integer;
  I,Number,X,Y,Id,N: Integer;

  procedure Flush;
  begin
    Request.Data:=@Block;
    Request.Count:=SizeOf(Block);
    Api.CopyOp(Api.Context,cmWrite,0,@Request);
    Inc(Request.Offset,SizeOf(Block));
    Used:=0
  end;

  procedure Word32(V: LongInt);
  begin
    Block[Used]:=V;
    Inc(Used);
    if Used=Length(Block) then Flush
  end;

  procedure Zeros(Count: Integer);
  begin
    while Count>0 do begin Word32(0); Dec(Count) end
  end;

  procedure Label16(S: PAnsiChar);
  var J: Integer;
      Text: array[0..3] of LongInt;
  begin
    for J:=0 to 3 do Text[J]:=0;
    J:=0;
    while (J<15) and (S[J]<>#0) do begin
      PAnsiChar(@Text)[J]:=S[J]; Inc(J)
    end;
    for J:=0 to 3 do Word32(Text[J])
  end;

  procedure PinLabel;
  var S: array[0..11] of AnsiChar;
      J,Tens: Integer;
  begin
    for J:=0 to 7 do S[J]:=PAnsiChar('ext pin ')[J];
    J:=8;
    Tens:=(Number+1) div 10;
    if Tens>0 then begin S[J]:=Chr(48+Tens); Inc(J) end;
    S[J]:=Chr(48+Number+1-10*Tens);
    S[J+1]:=#0;
    Label16(@S)
  end;

  function Coordinate(C: Integer): Cardinal;
  begin
    if C<-$8000 then Exit(0);
    if C>$7FFF then Exit($FFFF);
    Result:=C+$8000
  end;

  procedure Pad;
  begin
    Word32((Id+1)*256+Conductor);
    Word32(1); Word32(1);
    with Spec.Tool do begin
      Word32(Coordinate(X-Size) or (Coordinate(Y-Size) shl 16));
      Word32(Coordinate(X+Size) or (Coordinate(Y+Size) shl 16));
      Word32((Size shl 20) or (Drill shl 4) or PadStyle)
    end
  end;

begin
  if (Spec.Pins<0) or (Spec.Pins>65535) or (Spec.WithPad and (Spec.Pins>32767)) then
    Api.Fail(Api.Context,'model graph too large',nil);
  if Spec.WithPad and ((Cardinal(Spec.Tool.Size)>$FFF) or (Cardinal(Spec.Tool.Drill)>255)) then
    Api.Fail(Api.Context,'invalid pad dimensions',nil);
  N:=0;
  while (N<15) and (Name[N]<>#0) do begin
    if Name[N]='/' then Api.Fail(Api.Context,'invalid model name',nil);
    Path[N]:=Name[N]; Inc(N)
  end;
  if N=0 then Api.Fail(Api.Context,'invalid model name',nil);
  Path[N]:='.'; Path[N+1]:='m'; Path[N+2]:='d'; Path[N+3]:='l'; Path[N+4]:=#0;
  LengthPins:=(Spec.Pins+15) and not 15;
  if Spec.WithPad then LengthAll:=0 else LengthAll:=LengthPins;
  Objects:=1+Spec.Pins*(1+Ord(Spec.WithPad));
  Stride:=NamedWords+PadWords*Ord(Spec.WithPad);
  Root:=2+Objects+1+LengthAll+1+LengthPins;
  FileBytes:=((Root+NamedWords+Spec.Pins*Stride+1023) shr 10)*4096;
  Request.Source:=@Path;
  Api.CopyOp(Api.Context,cmDecode,0,@Request);
  Request.Source:=Request.Target;
  Api.CopyOp(Api.Context,cmBeginReplace,FileBytes,@Request);
  Request.Offset:=0;
  Used:=0;
  Word32(22); Word32(Objects);
  Word32(Root);
  for I:=0 to Spec.Pins-1 do begin
    Word32(Root+NamedWords+I*Stride);
    if Spec.WithPad then Word32(Root+2*NamedWords+I*Stride)
  end;
  Word32(LengthAll);
  for I:=0 to LengthAll-1 do
    if I<Spec.Pins then Word32(I+1) else Word32(-1);
  Word32(LengthPins);
  for I:=0 to LengthPins-1 do
    if I<Spec.Pins then Word32(1+PinIndex(Spec.Layout,I)*(1+Ord(Spec.WithPad)))
    else Word32(-1);
  Word32(ChipType);
  Word32(LengthAll); Word32(2+Objects);
  Word32(LengthPins); Word32(3+Objects+LengthAll);
  Word32(Spec.Width); Word32(Spec.Height);
  Zeros(4); Label16(Name);
  for I:=0 to Spec.Pins-1 do begin
    Id:=1+I*(1+Ord(Spec.WithPad));
    Number:=PinNumber(Spec.Layout,I);
    Location(Spec,Number,X,Y);
    Word32(Id*256+ExternalPin);
    if Spec.WithPad then Word32(Id+1) else Word32(-1);
    Word32(Number); Word32(0);
    Word32(X); Word32(Y);
    Zeros(5);
    if Spec.WithPad then begin PinLabel; Pad end else Zeros(4)
  end;
  if Used>0 then Zeros(Length(Block)-Used);
  Api.CopyOp(Api.Context,cmCommitReplace,0,@Request)
end;
end.
