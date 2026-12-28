{ XD access bits are denial bits (x,w,r in each four-bit field).
  The two execution attributes use positive logic. }
const
  RunPriv = $4000;
  RunUid = $8000;
  AllRights = $FFF;
  Pattern = 'purwxrwxrwx';
  Rights: array[0..10] of Word = (RunPriv,RunUid,4,2,1,$40,$20,$10,$400,$200,$100);
  RightsHelp =
    '   pro0 = P U R W X R W X R W X '#10+
    '   P    = ("P" | "p" | "-" | "+")'#10+
    '   U    = ("U" | "u" | "-" | "+")'#10+
    '   R    = ("R" | "r" | "-" | "+")'#10+
    '   W    = ("W" | "w" | "-" | "+")'#10+
    '   X    = ("X" | "x" | "-" | "+")'#10+
    '   pro1 = ("o"|"a"|"g") {("+"|"-") ("r"|"w"|"x"|"p"|"u")}'#10#10;
var
  IncludeBits,ExcludeBits: Integer;

  function Lower(C: AnsiChar): AnsiChar;
  begin
    if C in ['A'..'Z'] then Inc(C,32);
    Result := C
  end;

  function AbsoluteMode(S: PAnsiChar): Integer;
  var I: Integer;
      C: AnsiChar;

    procedure Bad;
    var Letter: AnsiChar;
        J: Integer;
    begin
      Text('  Illegal specification           : "'); Text(S); Text('"'#10'  must be "');
      Letter := Pattern[I+1]; Api.Write(Api.Context,@Letter,1);
      Text('" or "'); Dec(Letter,32); Api.Write(Api.Context,@Letter,1);
      Text('" or "-" or "+": ');
      for J:=0 to I do Text(' ');
      Text('^'#10);
      Stop(InvalidMode)
    end;

  begin
    I := 0;
    while (I<11) and (S[I]<>#0) do Inc(I);
    if I<11 then Bad;
    Result := AllRights;
    for I:=0 to 10 do begin
      C := Lower(S[I]);
      if C='-' then Continue;
      if (C<>'+') and (C<>Pattern[I+1]) then Bad;
      Result := Result xor Rights[I]
    end
  end;

  { Relative changes can be combined before the walk. The last mention
    of a bit wins. mknode accepts a single sign followed by permissions. }
  function RelativeMode(S: PAnsiChar; Node: Boolean): Boolean;
  var Shift,I,B: Integer;
      Plus: Boolean;
      Group: AnsiChar;
  begin
    Group := S[0];
    if not Node then Group := Lower(Group);
    case Group of
      'o': Shift := 0;
      'g': Shift := 4;
      'a': Shift := 8;
      else Exit(False)
    end;
    if not (S[1] in ['+','-']) or ((S[2]=#0) and not Node) then Exit(False);
    Plus := S[1]='+';
    I := 2;
    while S[I]<>#0 do begin
      case Lower(S[I]) of
        '+','-': begin
          if Node then Exit(False);
          Plus := S[I]='+';
          Inc(I); Continue
        end;
        'r': B := 4 shl Shift;
        'w': B := 2 shl Shift;
        'x': B := 1 shl Shift;
        'p': B := RunPriv;
        'u': B := RunUid;
        else Exit(False)
      end;
      if Plus=(B>=RunPriv) then begin
        IncludeBits := IncludeBits or B;
        ExcludeBits := ExcludeBits and not B
      end else begin
        IncludeBits := IncludeBits and not B;
        ExcludeBits := ExcludeBits or B
      end;
      Inc(I)
    end;
    Result := True
  end;
