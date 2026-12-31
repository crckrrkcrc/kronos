program UsrNew;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, StdIO, tskArgs, BIO, tskEnv, UsrFileIO;

{$I usrpcbfile.inc}

procedure Run;
{$I usrpcbmodel.inc}
var Path: TBoardPath;
    Root,I,J,K,Kind,Chip,Id,LibraryRoot,Turn,Count: Integer;
    Seen: array[0..6143] of Boolean;
    FileStem: array[0..16] of AnsiChar;
    Name: PAnsiChar;
    Request: TCopyRequest;

  procedure UseName(Id: Integer);
  var N: Integer; Source: PAnsiChar;
  begin
    Source:=NodeName(Id);
    N:=0;
    while (N<16) and (Source[N]<>#0) do begin
      if Source[N]='/' then StdIO.Fail('invalid model name');
      FileStem[N]:=Source[N]; Inc(N)
    end;
    if (N=0) or (FileStem[0]='.') then Bad;
    FileStem[N]:=#0; Name:=@FileStem
  end;

  function Replacement: Integer;
  var N: Integer;
  begin
    PathOf(Name,'.mdl',Path);
    Request.Source:=@Path; Request.Data:=@N;
    Request.Offset:=0; Request.Count:=4;
    if BIO.CopyOp(cmTryRead,0,@Request)<0 then begin
      Text('IO error, file "'); Text(@Path); Text('", ');
      if Request.Mode=copyMissing then Text('no such entry')
      else begin Text('error '); Number(Request.Mode) end;
      Text('.');
      Exit(Id)
    end;
    Result:=LoadModel(@Path,22)
  end;

begin
  if (tskArgs.WordCount=0) or tskArgs.HasFlag('-','h') then begin
    Text('usage: ');
    if tskEnv.GetEnv('NAME',Name,I) then Text(Name);
    Text(' <model>'#10); Exit
  end;
  Nodes:=0; UsedWords:=0;
  PathOf(tskArgs.WordAt(0),'.mdl',Path);
  LoadModel(@Path,22);
  Root:=Obj[0];
  { Follow the type order of the first chip instances. Repeated instances
    share one replacement. Keep the existing type if its library is absent. }
  Count:=Nodes;
  for I:=0 to Count-1 do Seen[I]:=False;
  for I:=0 to W[Root+1]-1 do begin
    Kind:=ListItem(Root+1,I);
    if (Kind<0) or (ModelTag(Kind)<>ChipTag) then Continue;
    Id:=W[Obj[Kind]+1];
    if (Id=-1) or (Id>=Count) then Continue;
    ObjectOf(Id,TypeTag);
    if not IsListMember(Root+1,Id) then Bad;
    if Seen[Id] then Continue;
    Seen[Id]:=True;
    UseName(Id);
    LibraryRoot:=Replacement;
    Text(' '); Field(Name); Text(#10);
    for J:=0 to W[Root+1]-1 do begin
      K:=ListItem(Root+1,J);
      if K<0 then Continue;
      if K=Id then W[W[Root+2]+1+J]:=LibraryRoot
      else if ModelTag(K)=ChipTag then begin
        Chip:=Obj[K]; Turn:=W[Chip+6];
        if (Turn< -1) or (Turn>3) then begin
          Text('Warning !!! Chip '); Field(NodeName(K)); Text(' rotate=');
          Number(Turn); Text(#10);
          W[Chip+6]:=Turn and 3
        end;
        if W[Chip+1]=Id then W[Chip+1]:=LibraryRoot
      end
    end
  end;
  UseName(0);
  PathOf(Name,'.mdl',Path);
  if not Matches(Name,tskArgs.WordAt(0)) then begin
    Request.Source:=@Path;
    BIO.CopyOp(cmCanCreate,0,@Request)
  end;
  WriteModel(@Path,False)
end;

begin
  Run
end.
