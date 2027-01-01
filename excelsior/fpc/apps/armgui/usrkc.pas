program UsrKc;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, ExArmClock, StdIO, tskArgs, BIO, osKernel, SysUtils;

procedure Run;
{$I usrtextio.inc}
type
  TEntry=record
    Name: array[0..255] of AnsiChar;
    Directory: Boolean
  end;
  TPanel=record
    Path: TName;
    Entries: array[0..511] of TEntry;
    Selected,Last: Integer
  end;
var
  Panels: array[0..1] of TPanel;
  Side,K: Integer;
  Source,Dest,Answer: TName;

  function Key: Integer;
  begin
    Service(cmFlush);
    Result:=osKernel.ClockOp(clkReadKey,clkEditorKey,nil)
  end;

  procedure Report(Code: Integer; Path: PAnsiChar);
  begin
    if Code<>0 then Service(cmDiagnostic,Path,Code)
  end;

  function ReadName(Prompt: PAnsiChar): Boolean;
  var N,C: Integer;
  begin
    Print(Prompt); N:=0;
    repeat
      C:=Key;
      if (C<0) or (C=27) then Exit(False);
      if C in [10,13] then Break;
      if C in [8,127] then begin
        if N>0 then begin Dec(N); Print(#8' '#8) end
      end else if (C>=32) and (C<128) and (N<255) then begin
        Answer[N]:=Chr(C); StdIO.WriteString(@Answer[N],1); Inc(N)
      end
    until False;
    Answer[N]:=#0; Print(#10);
    Result:=N>0
  end;

  function Confirm(Prompt: PAnsiChar; DefaultYes: Boolean=True): Boolean;
  var C: Integer;
  begin
    Print(Prompt); C:=Key;
    Result:=(DefaultYes and ((C=13) or (C=10))) or (C=Ord('y')) or (C=Ord('Y'))
  end;

  procedure Refresh(var P: TPanel);
  var Pattern: TName;
      Code,I: Integer;
  begin
    Join(Pattern,@P.Path,'*');
    P.Last:=0;
    P.Entries[0].Name[0]:='.'; P.Entries[0].Name[1]:='.'; P.Entries[0].Name[2]:=#0;
    P.Entries[0].Directory:=True;
    Code:=Service(cmStart,@Pattern);
    if Code=0 then begin
      Code:=Service(cmAdvance);
      if Code=1 then begin
        while Service(cmNext)=1 do begin
          if Equal(Req.Name,'.') or Equal(Req.Name,'..') then Continue;
          if (P.Last=High(P.Entries)) or (Span(Req.Name)>255) then begin
            Print('Directory too large'#10); Break
          end;
          Inc(P.Last);
          with P.Entries[P.Last] do begin
            Directory:=Req.Mode and 1<>0;
            for I:=0 to Span(Req.Name) do Name[I]:=Req.Name[I]
          end
        end;
        Code:=0
      end
    end;
    Report(Code,@P.Path);
    if P.Selected>P.Last then P.Selected:=P.Last
  end;

  procedure Show;
  var I,J,F,L: Integer;
  begin
    Print(#27'[2J'#27'[H Kronos Commander'#10);
    for I:=0 to 1 do with Panels[I] do begin
      if Side=I then Print('> ') else Print('  ');
      Print(@Path); Print(#10);
      F:=Selected-4; if F<0 then F:=0;
      L:=F+7; if L>Last then L:=Last;
      for J:=F to L do begin
        if J=Selected then Print('* ') else Print('  ');
        Print(@Entries[J].Name);
        if Entries[J].Directory then Print('/');
        Print(#10)
      end
    end;
    Print('Tab Panel  Enter Open  3 View  5 Copy  6 Move  7 Mkdir  8 Delete  0 Quit'#10)
  end;

  procedure View;
  var Buf: array[0..4095] of Byte;
      Pos,N,I,Rows: Integer;
  begin
    if Service(cmStat,@Source)<>0 then Exit;
    Pos:=0; Rows:=0;
    while Pos<Req.Size do begin
      N:=Req.Size-Pos; if N>Length(Buf) then N:=Length(Buf);
      ReadBytes(@Source,Pos,@Buf,N); Inc(Pos,N);
      for I:=0 to N-1 do begin
        if Buf[I] in [10,30] then begin
          Print(#10); Inc(Rows);
          if Rows>=20 then begin
            if Key in [27,113] then Exit;
            Rows:=0
          end
        end else if (Buf[I]>=32) and (Buf[I]<127) then StdIO.WriteString(@Buf[I],1)
      end
    end;
    Print(#10'Press a key'); Key
  end;

  procedure Act;
  var Code,N: Integer;
  begin
    with Panels[Side] do begin
      Join(Source,@Path,@Entries[Selected].Name);
      if K=55 then begin
        if not ReadName('Create the directory: ') then Exit;
        Join(Dest,@Path,@Answer);
        Report(Service(cmMakeDir,@Dest),@Dest)
      end else if (K=13) or (K=10) or (K=51) then begin
        if Entries[Selected].Directory then begin
          if Selected=0 then begin
            N:=Span(@Path);
            while (N>1) and (Path[N-1]<>'/') do Dec(N);
            if N>1 then Dec(N);
            Path[N]:=#0
          end else Save(Path,@Source);
          Selected:=0
        end else View
      end else if Selected>0 then begin
        if K=56 then begin
          Print(@Source);
          if Confirm(' Delete? [y/N] ',False) then Report(Service(cmUnlink,@Source),@Source)
        end else if (K=53) or (K=54) then begin
          if Entries[Selected].Directory then begin Print('Select a file'#10); Exit end;
          Join(Dest,@Panels[1-Side].Path,@Entries[Selected].Name);
          Print(@Dest);
          if not Confirm(' Continue? [Y/n] ') then Exit;
          Req.Owner:=-1; Req.Flags:=copyExclusive or copyVerify; Req.Target:=@Dest;
          Code:=Service(cmTransfer,@Source);
          Report(Code,@Dest);
          if (Code=0) and Req.Copied and (K=54) then Report(Service(cmUnlink,@Source),@Source)
        end
      end
    end
  end;

begin
  Save(Panels[0].Path,SysUtils.GetCurrentDir);
  Save(Panels[1].Path,@Panels[0].Path);
  Panels[0].Selected:=0; Panels[1].Selected:=0; Side:=0;
  Refresh(Panels[0]); Refresh(Panels[1]);
  repeat
    Show; K:=Key;
    if K<0 then Break;
    case K of
      9: Side:=1-Side;
      128: if Panels[Side].Selected>0 then Dec(Panels[Side].Selected);
      129: if Panels[Side].Selected<Panels[Side].Last then Inc(Panels[Side].Selected);
      134: Panels[Side].Selected:=0;
      135: Panels[Side].Selected:=Panels[Side].Last;
      48,27: if Confirm('Do you want to quit the commander? [Y/n] ') then Break;
      10,13,51,53,54,55,56: begin
        Act; Refresh(Panels[0]); Refresh(Panels[1])
      end
    end
  until False;
  Print(#10)
end;

begin
  Run
end.
