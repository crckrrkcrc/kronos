unit UsrGenLib;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmCopy, UsrFootprint;

{ pedTools validates the signatures of the entire table before allowing
  any record to influence the geometry. Only tool number 5 is used here. }
procedure ReadTool(const Api: TArmApi; out Tool: TPad);
var Data: array[0..31,0..7] of LongInt;
    R: TCopyRequest;
    I: Integer;
begin
  Tool.Size:=0; Tool.Drill:=0;
  R.Source:='ped.tools'; R.Data:=@Data; R.Count:=SizeOf(Data); R.Offset:=0;
  if Api.CopyOp(Api.Context,cmTryRead,0,@R)<>SizeOf(Data) then Exit;
  for I:=0 to 31 do if Data[I,7]<>$ABCD+I then Exit;
  Tool.Size:=Data[5,1]; Tool.Drill:=Data[5,2]
end;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var Command: PAnsiChar;
    LengthName: LongInt;
    Spec: TPackage;

  function Called(S: PAnsiChar): Boolean;
  var I: Integer;
  begin
    I:=0;
    while (S[I]<>#0) and (S[I]=Command[I]) do Inc(I);
    Result:=(S[I]=#0) and (Command[I]=#0)
  end;

  procedure Model(Name: PAnsiChar; Kind: TLayout; Pins,Width,Height: Integer);
  begin
    Api.Write(Api.Context,Name,-1);
    Api.Write(Api.Context,#10,1);
    Spec.Layout:=Kind;
    Spec.Pins:=Pins;
    Spec.Width:=Width;
    Spec.Height:=Height;
    if Kind=SingleRow then Spec.Pitch:=96 else Spec.Pitch:=Height;
    if (Kind=SingleRow) and (Pins=2) then Spec.Pitch:=Width;
    SavePackage(Api,Name,Spec)
  end;

  procedure Dip(Name: PAnsiChar; Rows,Pins: Integer);
  begin
    Model(Name,DoubleRow,Pins,(Pins div 2-1)*96,Rows*96)
  end;

  procedure Sip(Name: PAnsiChar; Pins: Integer);
  begin
    Model(Name,SingleRow,Pins,(Pins-1)*96,96)
  end;

begin
  if not Api.GetEnv(Api.Context,'NAME',Command,LengthName) then Command:='genlib.pas';
  if (Api.Argc=1) and (Api.Argv[0][0]='-') and (Api.Argv[0][1]='h') and
     (Api.Argv[0][2]=#0) then begin
    Api.Write(Api.Context,'usage: ',-1);
    Api.Write(Api.Context,Command,-1);
    Api.Write(Api.Context,' Generate component .mdl files in the current directory.'#10,-1);
    Exit
  end;
  Spec.WithPad:=not (Called('genlib_cds.pas') or Called('genlib10.pas'));
  if not Spec.WithPad then begin
    Model('SNP59',GridConnector,96,31*96,2*96);
    Model('PLAN18',Plan18,18,4*96,8*96);
    Exit
  end;
  ReadTool(Api,Spec.Tool);
  Model('SNP59',Matrix,96,31*96,2*96);
  Dip('DIP8',3,8);
  Dip('DIP14',3,14);
  Dip('DIP16',3,16);
  Dip('DIP18',3,18);
  Dip('DIP20',3,20);
  Dip('DIP24',6,24);
  Dip('DIP28',6,28);
  Dip('DIP40',6,40);
  { The historical SIP8 entry actually has ten pins. }
  Sip('SIP8',10);
  Sip('SIP10',10);
  Model('PLN42',Planar,42,10*96,10*96);
  Model('PLN48',Planar,48,11*96,10*96);
  Sip('MLT125',2);
  Sip('STR3',3);
  Sip('PIN',1);
  Model('RH',SingleRow,2,4*96,96);
  Sip('STR32',32);
  Dip('DIP64',9,64);
  Dip('CON6',1,6);
  if Called('genlib.pas') then Dip('CON16',1,16);
  Dip('DIP18W',4,18)
end;
end.
