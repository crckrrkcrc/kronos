{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, StdIO, tskArgs, tskEnv, BIO;

{ hi.m reads HISTORY and expands the error in the first pair of brackets.
  A catalog can be a text file or an active LEXICON service. }
procedure Run;
{$I usrtextio.inc}
var
  History: TName;
  Data: PAnsiChar;
  Count,I,TaskId,Code,First,Last: Integer;

  function Number(S: PAnsiChar; out Value: Integer): Boolean;
  var N,D,Base: Integer;
  begin
    Value:=0; N:=0;
    while S[N] in ['0'..'9','A'..'F','a'..'f'] do Inc(N);
    if N=0 then Exit(False);
    if S[N] in ['h','H'] then Base:=16 else Base:=10;
    while N>0 do begin
      case S^ of
        'a'..'f': D:=Ord(S^)-Ord('a')+10;
        'A'..'F': D:=Ord(S^)-Ord('A')+10
      else D:=Ord(S^)-48 end;
      if (D>=Base) or ((Base=16) and (Value>$7FFFFFF)) or
         ((Base=10) and ((Value>214748364) or ((Value=214748364) and (D>7)))) then Exit(False);
      Value:=Value*Base+D;
      Inc(S); Dec(N)
    end;
    Result:=True
  end;

  procedure Message;
  var Path: TName;
      Page: array[0..copyChunk div 4-1] of Cardinal;
      Line: array[0..2047] of AnsiChar;
      Key: PAnsiChar;
      Size,Offset,J,N,L,Id: Integer;
      IsUTF8: Boolean;

    function Match: Boolean;
    var K: Integer;
    begin
      Line[L]:=#0;
      Key:=@Line;
      while Key^=' ' do Inc(Key);
      if not Number(Key,Id) or (Id<>Code) then Exit(False);
      while Key^ in ['0'..'9','A'..'F','a'..'f'] do Inc(Key);
      if Key^ in ['h','H'] then Inc(Key);
      if Key^<>' ' then Exit(False);
      Inc(Key);
      Print(' ');
      if not IsUTF8 then begin
        Service(cmDecode,Key);
        Key:=Req.Target
      end;
      K:=Span(Key);
      StdIO.WriteString(Key,K);
      Result:=True
    end;

  begin
    if not tskEnv.GetEnv('MSG',Key,N) or (N=0) then Key:='/etc/SYSERR.ENG';
    Save(Path,Key);
    if Service(cmReadMessages,@Path)<>0 then begin
      if Service(cmStat,@Path)<>0 then Exit;
      if Req.Size>1024*1024 then Exit;
      Service(cmOpen,@Path)
    end;
    Size:=Req.Size; Offset:=0; L:=0;
    while Offset<Size do begin
      N:=Size-Offset; if N>copyChunk then N:=copyChunk;
      Req.Offset:=Offset; Req.Count:=N; Req.Data:=@Page;
      Service(cmRead);
      for J:=0 to N-1 do begin
        if PByte(@Page)[J] in [0,10,13,30] then begin
          IsUTF8:=PByte(@Page)[J] in [10,13];
          if (L>0) and Match then Exit;
          L:=0
        end else if L<High(Line) then begin
          Line[L]:=AnsiChar(PByte(@Page)[J]); Inc(L)
        end
      end;
      Inc(Offset,N)
    end;
    IsUTF8:=False;
    if L>0 then Match
  end;

begin
  {$ifndef TURBO_HISTORY}
  if (tskArgs.WordCount=0) and not Flag('h') then begin
  {$endif}
    if not tskEnv.GetEnv('HISTORY',Data,Count) then begin
      Print('No history'#10); Exit
    end;
  {$ifndef TURBO_HISTORY}
  end else begin
    if Flag('h') or not Number(WordAt(0),TaskId) then begin
      Print('   "hi"   history utility program    (c) KRONOS'#10+
            'usage:'#10'    hi [task_no] [-h]'#10);
      Exit
    end;
    if Service(cmHistory,nil,TaskId)=0 then begin
      Print('no such task '); StdIO.WriteNumber(TaskId); Print(#10); Exit
    end;
    Data:=Req.Target
  end;
  {$endif}
  Save(History,Data);
  if History[0]=#0 then begin Print(#10); Exit end;
  I:=1;
  while (History[I]<>#0) and (History[I]<>'#') do Inc(I);
  Last:=I-1;
  while (Last>0) and (History[Last]<>']') do Dec(Last);
  First:=Last;
  while (First>0) and (History[First]<>'[') do Dec(First);
  if (History[0]='[') and (Last>0) and (First=0) then begin
    Count:=1;
    while (Count<Last) and (History[Count]<>':') do Inc(Count);
    if Count<Last then begin
      Print(#10);
      StdIO.WriteString(@History[1],Count-1);
      for TaskId:=Count to 16 do Print(' ');
      Print('| ');
      Code:=copyMissing;
      Message;
      Print(#10'                | ');
      Inc(Count);
      while (Count<Last) and (History[Count]=' ') do Inc(Count);
      while (Count<Last) and (History[Last-1]=' ') do Dec(Last);
      if Count<Last then begin
        StdIO.WriteString(@History[Count],Last-Count);
        Print(' <- ')
      end;
      Print(#10); Exit
    end
  end;
  if Last>0 then StdIO.WriteString(@History,Last+1)
  else StdIO.WriteString(@History,I);
  if (Last>0) and (History[First]='[') and Number(@History[First+1],Code) then Message;
  Print(#10);
  if History[I]='#' then begin
    Inc(I);
    while History[I]<>#0 do begin
      if History[I]='{' then Print(#10)
      else begin
        if History[I]=':' then Print(' |')
        else StdIO.WriteString(@History[I],1)
      end;
      Inc(I)
    end;
    Print(#10)
  end
end;

begin
  Run
end.
