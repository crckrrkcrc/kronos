program UsrHuman;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, ExArmAdmin, ExArmClock, StdIO, tskArgs, tskEnv, BIO, osKernel;

procedure Run;
const Default='G    000 root'#30'U +  000 su         0 "X"       shell'#30;
{$I usrtextio.inc}
var
  J: Integer;
  Path: TName;
  Data: array[0..81919] of AnsiChar;
  Entries: array[0..255] of TArmAccount;
  P,Count,Size,Line,At: Integer;
  FileInfo: TAdminRequest;

  procedure Bad(Msg: PAnsiChar);
  begin
    Print('error in "PASS.WD" line='); StdIO.WriteNumber(Line);
    Print(' column='); StdIO.WriteNumber(P-At); Print(#10'*** '); Print(Msg);
    Error(' ***')
  end;

  procedure Spaces;
  begin
    while (P<Size) and (Data[P] in [#9,' ']) do Inc(P)
  end;

  function ReadId: Integer;
  begin
    Spaces; Result:=0;
    if (P>=Size) or not (Data[P] in ['0'..'9']) then Bad('number expected');
    while (P<Size) and (Data[P] in ['0'..'9']) do begin
      Result:=Result*10+Ord(Data[P])-48;
      if Result>127 then Bad('number out of range');
      Inc(P)
    end
  end;

  procedure Field(Dest: PAnsiChar; Capacity: Integer; Kind: AnsiChar);
  var N: Integer;
  begin
    Spaces; N:=0;
    if Kind='"' then begin
      if (P>=Size) or (Data[P]<>'"') then Bad('"password" expected');
      Inc(P)
    end;
    while (P<Size) and not (Data[P] in [#0,#10,#13,#30]) do begin
      if (Kind<>#0) and (Data[P] in [#9,' ','"']) then Break;
      if (N>=Capacity-1) or (Data[P]<#32) then Bad('invalid field');
      Dest[N]:=Data[P]; Inc(N); Inc(P)
    end;
    if Kind='"' then begin
      if (P>=Size) or (Data[P]<>'"') then Bad('"password" expected');
      Inc(P)
    end else if N=0 then Bad('name expected');
    Dest[N]:=#0
  end;

  procedure Parse;
  var I: Integer;
  begin
    Count:=0; P:=0; Line:=0;
    while P<Size do begin
      At:=P; Inc(Line);
      if Data[P] in [#10,#13,#30] then begin Inc(P); Continue end;
      if Count=Length(Entries) then Bad('too many records');
      with Entries[Count] do begin
        Kind:=Data[P]; Inc(P);
        if not (Kind in ['G','U']) then Bad('"U" or "G" expected');
        Spaces;
        Priv:=Ord((P<Size) and (Data[P]='+')); Inc(P,Priv);
        Entries[Count].Id:=ReadId;
        Field(@Name,Length(Name),' ');
        if Kind='U' then begin
          Group:=ReadId;
          Field(@Password,Length(Password),'"');
          Field(@Command,Length(Command),#0)
        end else begin
          Group:=Entries[Count].Id;
          Password[0]:=#0; Command[0]:=#0
        end;
        for I:=0 to Count-1 do
          if (Entries[I].Kind=Kind) and
             ((Entries[I].Id=Entries[Count].Id) or Equal(@Entries[I].Name,@Name)) then
            Bad('duplicate account')
      end;
      Inc(Count);
      Spaces;
      if (P<Size) and not (Data[P] in [#10,#13,#30]) then Bad('illegal syntax')
    end;
    if Count=0 then Bad('empty file')
  end;

  procedure Resolve;
  var Env: PAnsiChar; Len,K: Integer;
      Dir: TName;
  begin
    if not tskEnv.GetEnv('ETC',Env,Len) then Env:='.';
    repeat
      K:=0;
      while not (Env^ in [#0,' ',':']) do begin
        if K=High(Dir) then Error('ETC directory too long');
        Dir[K]:=Env^; Inc(K); Inc(Env)
      end;
      Dir[K]:=#0; Join(Path,@Dir,'PASS.WD');
      if Stat(@Path) or (Env^=#0) then Exit;
      while Env^ in [' ',':'] do Inc(Env)
    until False
  end;

  procedure TrustedFile;
  begin
    FileInfo.Path:=@Path;
    Check(osKernel.AdminOp(amStat,0,@FileInfo),@Path);
    if FileInfo.Owner<>0 then Error('"PASS.WD" do not belong to SU!')
  end;

  procedure Edit;
  var S: array[0..279] of AnsiChar;
      I,K,N,Old: Integer;
  begin
    if Service(cmInteractive)=0 then Error('human: interactive console required');
    repeat
      Print('Users and groups. Enter a G or U record, -U ID or -G ID to delete, W to write, Esc to cancel.'#10);
      for I:=0 to Count-1 do with Entries[I] do begin
        StdIO.WriteString(@Kind,1); Print(' '); StdIO.WriteNumber(Id); Print(' ');
        Print(@Name);
        if Kind='U' then begin Print('  '); StdIO.WriteNumber(Group); Print(' '); Print(@Command) end;
        Print(#10)
      end;
      Print('> '); Service(cmFlush); N:=0;
      repeat
        K:=osKernel.ClockOp(clkReadKey,1,nil);
        if (K<0) or (K=27) then Exit;
        if (K=8) and (N>0) then Dec(N)
        else if (K>=32) and (K<=255) and (N<High(S)) then begin S[N]:=Chr(K); Inc(N) end
      until K in [10,13];
      Print(#10); S[N]:=#0;
      if Equal(@S,'W') or Equal(@S,'w') then begin
        Parse;
        SaveFile(@Path,@Data,Size);
        Print('execute "human -i" to update changes into working system'#10); Exit
      end;
      if (N=0) or not (S[0] in ['G','U','-']) then Continue;
      Old:=Size;
      if Size>Length(Data)-N-2 then Error('file too large');
      if (Size>0) and not (Data[Size-1] in [#10,#13,#30]) then begin Data[Size]:=#30; Inc(Size); Inc(Old) end;
      for I:=0 to N-1 do begin Data[Size]:=S[I]; Inc(Size) end;
      Data[Size]:=#30; Inc(Size);
      P:=Old; Spaces;
      if Data[P]='-' then Inc(P);
      K:=Ord(Data[P]); Inc(P); Spaces;
      if Data[P]='+' then Inc(P);
      N:=ReadId;
      P:=0;
      while P<Old do begin
        At:=P;
        if Ord(Data[P])=K then begin
          Inc(P); Spaces;
          if Data[P]='+' then Inc(P);
          if ReadId=N then begin
            while (P<Old) and not (Data[P] in [#10,#13,#30]) do Inc(P);
            if P<Old then Inc(P);
            for I:=P to Size-1 do Data[At+I-P]:=Data[I];
            Dec(Size,P-At); Dec(Old,P-At);
            Break
          end
        end;
        while (P<Old) and not (Data[P] in [#10,#13,#30]) do Inc(P);
        Inc(P)
      end;
      if S[0]='-' then Size:=Old;
      Parse
    until False
  end;

begin
  if Flag('h') then begin
    Print(#10'  "human" user manager utility program    (c) KRONOS'#10+
      'usage:'#10'     human [-i] [-e]'#10#10+
      ' -h: help'#10' -i: load   password file'#10' +c: create password file'#10#10+
      '                                   John, May 05 90'#10);
    Exit
  end;
  if osKernel.AdminOp(amCanEditAccounts,0,nil)<>0 then Error('human: superuser required');
  Resolve;
  if tskArgs.HasFlag('+','c') and not Flag('i') then begin
    if Stat(@Path) then Error('PASS.WD already exists');
    Check(Service(cmCanCreate,@Path),@Path);
    for J:=1 to Length(Default) do Data[J-1]:=Default[J];
    Service(cmResize,nil,Length(Default)); WriteBytes(@Data,Length(Default),0);
    Service(cmCreate); Exit
  end;
  TrustedFile;
  Check(Service(cmStat,@Path),@Path);
  Size:=Req.Size;
  if (Size<1) or (Size>Length(Data)) then Error('invalid PASS.WD size');
  ReadBytes(@Path,0,@Data,Size);
  Parse;
  if Flag('i') then Check(osKernel.AdminOp(amAccounts,Count,@Entries),@Path)
  else Edit
end;

begin
  Run
end.
