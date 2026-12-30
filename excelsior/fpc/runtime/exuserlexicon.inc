procedure Run38(var PC: Integer; const D: TDirectContext);
const
  GuestNil = $7FFFFF80;
var
  N,Id,Path,Last,Dest,Fmt,Arg,Bound,HighArg,Code,Data,Success,LastError: Integer;
  {$I exuserioformat.inc}

  procedure LoadSystem;
  const
    DefaultFile = '/etc/SYSERR.ENG';
  var P,I,Handle: Integer;
  begin
    D.WriteWord(D.Global(2),GuestNil);
    D.WriteWord(D.Global(4),0);
    P := D.Service(ioGetSetting,0,0);
    if P=0 then begin
      P := D.Reserve((Length(DefaultFile)+3) div 4);
      for I := 1 to Length(DefaultFile) do D.WriteByte(P,I-1,Ord(DefaultFile[I]));
      Handle := D.Service(ioOpenCatalog,P,Length(DefaultFile)-1);
    end else begin
      Handle := D.Service(ioOpenCatalog,P+1,D.ReadWord(P)-1);
    end;
    D.Service(ioSelectCatalog,Handle,0);
    if D.Service(ioCatalogStatus,Handle,1)<>0 then begin
      D.WriteWord(D.Global(5),Handle);
    end else begin
      D.Service(ioCloseCatalog,Handle,0);
      D.WriteWord(D.Global(5),GuestNil);
    end;
    D.ResultWord(0);
  end;

begin
  N := 0;
  while (N<=7) and (LexiconEntry[N]<>PC) do Inc(N);
  case N of
    0: LoadSystem;
    1: begin
      Last := D.Argument();
      Path := D.Argument();
      Dest := D.Check(D.Argument());
      Id := D.Service(ioOpenCatalog,Path,Last);
      if D.Service(ioCatalogStatus,Id,1)<>0 then D.WriteWord(Dest,Id)
      else begin
        LastError := D.Service(ioCatalogError,Id,0);
        D.Service(ioCloseCatalog,Id,0);
        D.WriteWord(Dest,GuestNil);
        D.WriteWord(D.Global(3),0);
        D.WriteWord(D.Global(4),LastError);
        D.ReturnFrame();
        Exit;
      end;
    end;
    2: begin
      Dest := D.Check(D.Argument());
      Code := D.Argument();
      Id := D.Argument();
      if Id=0 then D.Trap(2);
      Data := D.Reserve(2);
      D.WriteWord(Data,Code);
      D.WriteWord(Data+1,Dest);
      D.Service(ioPublish,Id,Data);
    end;
    3: begin
      Dest := D.Check(D.Argument());
      D.WriteWord(Dest,GuestNil);
      D.WriteWord(D.Check(Dest+1),-1);
    end;
    4,6: begin
      HighArg := D.Argument();
      Arg := D.Argument();
      Bound := D.Argument();
      Fmt := D.Argument();
      Code := D.Argument();
      Data := FormatText(Fmt,Bound,Arg,HighArg);
      if N=4 then begin
        Id := D.ReadWord(D.Frame-1);
        if Id=0 then D.Trap(2);
        Dest := D.ReadWord(D.Frame-2);
        Last := D.ReadWord(D.Frame-3);
      end else begin
        Id := 0;
        Dest := D.ReadWord(D.Frame-1);
        Last := D.ReadWord(D.Frame-2);
      end;
      FormatCode(Code,Id,Data,Last,Dest);
    end;
    5: begin
      Dest := D.Check(D.Argument());
      Id := D.ReadWord(Dest);
      if Id<>GuestNil then begin
        D.Service(ioCloseCatalog,Id,0);
        if D.ReadWord(D.Global(5))=Id then begin
          D.WriteWord(D.Global(5),GuestNil);
          D.Service(ioSelectCatalog,GuestNil,0);
        end;
        D.WriteWord(Dest,GuestNil);
      end;
    end;
    7: begin
      Id := D.Argument();
      D.Service(ioSelectCatalog,Id,0);
      D.WriteWord(D.Global(5),Id);
    end;
  else D.Trap(1) end;
  if N in [1,2,4,6] then begin
    Success := D.Service(ioCatalogStatus,Id,1);
    D.WriteWord(D.Global(3),Success);
    if Success=0 then D.WriteWord(D.Global(4),D.Service(ioCatalogError,Id,0));
  end else D.WriteWord(D.Global(3),1);
  D.ReturnFrame();
end;