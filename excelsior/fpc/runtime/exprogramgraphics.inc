function GraphicsImport(const Name: string): Boolean;
var ModuleName,Op: string; P: Integer;
begin
  P := Pos('.',Name);
  ModuleName := System.Copy(Name,1,P-1);
  Op := System.Copy(Name,P+1,MaxInt);
  case ModuleName of
    'Fonts': case Op of
      'FONT','pack','copy','write','new','unpack','dispose','font','read','done','error','packed','prop','italic': Exit(True);
    end;
    'Screen': case Op of
      'attach','op','COLOR','PALETTE','set_palette','set_ldcx','set_ldcy','state','done','error','nop','refresh','refreshw','loophole','bitmap': Exit(True);
    end;
    'pmWnd','BMG': begin
      case Op of
        'TOOL','BLOCK','rep','or','xor','bic','grid','pattern','fill','bblt','dline','circle','circlef','ring','arc','arc3','trif',
        'dot','line','rect','frame','scroll','erase',
        'width','margin','lenght','write','xwrite','writech','print','xprint': Exit(True);
      end;
      if ModuleName='BMG' then begin
        case Op of 'BITMAP','BMD','cross','ellipse0','ellipse0f','polyline0','polyline1','offset': Exit(True) end;
      end else case Op of
        'PAINT','normal','deep','scr','img','hline','vline','image','mode','mask','object','manager',
        'painter','boarder','refreshbox','refreshboard','savebox','WINDOW','new','dispose','open','close','move','resize','inner','refresh','refreshall',
        'ontop','onbottom','upperthen','putover','putunder','locate','up','dw',
        'desktop','top','bottom','done','error','scrW','scrH','scrM': Exit(True);
      end;
    end;
  end;
  Result := DesktopImport(Name);
end;

{$if defined(EX_BARE_GUI) or (defined(ultibo) and not defined(EX_RPI_UART))}
function TTaskImports.PumpMouse(Timeout: Integer): Boolean;
var Started: QWord;
begin
  Started:=GetTickCount64;
  repeat
    if PumpRpiMouse(WindowStack.Cursor.Mouse) then Exit(True);
    if GetTickCount64-Started>=QWord(Timeout) then Exit(False);
    Sleep(1);
  until False;
end;
{$endif}

function TTaskImports.Windows: TDesktop;
begin
  if WindowStack=nil then begin
    WindowStack := TDesktop.Create(GraphScreen);
    {$if defined(EX_BARE_GUI) or (defined(ultibo) and not defined(EX_RPI_UART))}
    WindowStack.Cursor.Mouse.Pump:=@PumpMouse;
    {$endif}
  end;
  Result := WindowStack;
end;

function TTaskImports.GraphLookup(const Name: string): ICell;
begin
  if System.Copy(Name,1,5)='pmWM.' then Exit(Windows.WMValue(System.Copy(Name,6,MaxInt)));
  if System.Copy(Name,1,6)='pmCrs.' then Exit(Windows.Cursor.Lookup(System.Copy(Name,7,MaxInt)));
  if System.Copy(Name,1,4)='CPD.' then Exit(Windows.Cursor.Mouse.Lookup(System.Copy(Name,5,MaxInt)));
  case Name of
    'Fonts.font': begin
      if BuiltinFont=nil then BuiltinFont := DefaultFont;
      Result := BuiltinFont.V.Clone;
    end;
    'Fonts.done': Result := Bool(FontOK);
    'Fonts.error': Result := Num(FontError);
    'Fonts.packed': Result := Builtin('BITSET',[Num(4)]);
    'Fonts.italic': Result := Builtin('BITSET',[Num(2)]);
    'Fonts.prop': Result := Builtin('BITSET',[Num(1)]);
    'Screen.state': Result := Builtin('ADR',[GraphScreen.State]);
    'Screen.done': Result := Bool(GraphScreen.Done);
    'Screen.error': Result := Num(GraphScreen.Error);
    'Screen.bitmap': Result := Num(ExDefScreen.K_bitmap);
    'pmWnd.normal': Result := Builtin('BITSET',[Num(3)]);
    'pmWnd.scr': Result := Builtin('BITSET',[Num(1)]);
    'pmWnd.img': Result := Builtin('BITSET',[Num(2)]);
    'pmWnd.deep': Result := Builtin('BITSET',[Num(4)]);
    'BMG.rep','pmWnd.rep': Result := Num(0);
    'BMG.or','pmWnd.or': Result := Num(1);
    'BMG.xor','pmWnd.xor': Result := Num(2);
    'BMG.bic','pmWnd.bic': Result := Num(3);
  else Result := Windows.Lookup(System.Copy(Name,7,MaxInt)) end;
end;

function TTaskImports.ReadFont(const Name: string; out Font: ICell): Cardinal;
var FontPaths: TExPaths; FileRef: TExBIO; Found: string; Data: TBytes;
begin
  Font := nil;
  FontPaths := TExPaths.Create(Task.Files);
  FileRef := TExBIO.Create(Task.Files);
  try
    if FontPaths.GetPaths(Task.Env,'FNT')<>K_ok then FontPaths.OpenPaths('.');
    Result := FontPaths.Lookup(FileRef,Name,'r',Found);
    if Result<>K_ok then Exit;
    if (FileRef.Eof<40) or (FileRef.Eof>MaxFileBytes) then Exit(K_bad_desc);
    SetLength(Data,FileRef.Eof);
    Result := FileRef.Read(Data,Length(Data));
    if Result<>K_ok then Exit;
    if FileRef.IoLen<>Length(Data) then Exit(K_bad_desc);
    Font := DecodeFont(Data);
    if Font=nil then Result := K_bad_desc;
  finally
    FileRef.Free;
    FontPaths.Free;
  end;
end;

function TTaskImports.GraphCall(const Name: string; const A: array of ICell): ICell;
var Op,S: string; IsWindow: Boolean; F: ICell; Code: Cardinal; B: TBrush;
    I,X,Y: Integer; Src: TBrush; Pattern: Cardinal; FileRef: TExBIO; Data: TBytes;
  function DrawingWords(Start: Integer): ICell;
  var Items: array of ICell; J: Integer;
  begin
    if (High(A)=Start) and (A[Start].V.Kind='SEQ') then Exit(A[Start]);
    SetLength(Items,Length(A)-Start);
    for J:=Start to High(A) do Items[J-Start]:=A[J];
    Result:=SequenceOf(Items);
  end;
begin
  Result := nil;
  if System.Copy(Name,1,5)='pmWM.' then begin
    S:='';
    if Name='pmWM.print' then S:=FormatArgs(A,3);
    Exit(Windows.WMCall(System.Copy(Name,6,MaxInt),A,S));
  end;
  if System.Copy(Name,1,6)='pmCrs.' then begin Windows.Cursor.Call(System.Copy(Name,7,MaxInt),A); Exit end;
  if System.Copy(Name,1,4)='CPD.' then begin Windows.Cursor.Mouse.Call(System.Copy(Name,5,MaxInt),A,Result); Exit end;
  case Name of
    'Fonts.new','Fonts.read': begin
      if Name='Fonts.read' then Code := ReadFont(A[1].V.AsText,F)
      else begin
        F := NewFont(A[1].V.N,A[2].V.N,A[3].V.N,A[4].V.N,A[5].V.N);
        if F=nil then Code := K_bad_parm else Code := K_ok;
      end;
      FontOK := Code=K_ok;
      if FontOK then A[0].V.Put(F)
      else begin FontError := Code; A[0].V.Put(Num(0)) end;
      Exit;
    end;
    'Fonts.write','Fonts.copy','Fonts.pack': begin
      Code:=K_ok;
      if not A[0].V.HasTarget then Code:=K_bad_desc
      else if Name='Fonts.pack' then FontOf(A[0]).PackGlyphs
      else if Name='Fonts.copy' then begin
        if not A[2].V.HasTarget or not FontOf(A[0]).CopyGlyph(A[1].V.N,FontOf(A[2]),A[3].V.N) then
          Code:=K_bad_parm;
      end else begin
        Data:=FontOf(A[0]).Encode;
        FileRef:=TExBIO.Create(Task.Files);
        try
          Code:=FileRef.Open(A[1].V.AsText,'w',True,CreationMask);
          if Code=K_ok then begin
            Code:=FileRef.Write(Data,Length(Data));
            if Code=K_ok then Code:=FileRef.Close else FileRef.Close;
          end;
        finally FileRef.Free end;
      end;
      FontOK:=Code=K_ok;
      if not FontOK then FontError:=Code;
      Exit;
    end;
    'Fonts.unpack': begin
      FontOK := A[0].V.HasTarget;
      if FontOK then FontOf(A[0]).UnpackGlyphs else FontError := K_bad_desc;
      Exit
    end;
    'Fonts.dispose': begin A[0].V.Put(Num(0)); Exit end;
    'Screen.attach','Screen.op','Screen.nop','Screen.refresh','Screen.refreshw','Screen.loophole',
    'Screen.set_palette','Screen.set_ldcx','Screen.set_ldcy': begin
      GraphScreen.Control(Name,A);
      Exit;
    end;
    'BMG.cross': begin
      A[0].V.Put(BlockValue(Cross(GetBox(A[1]),GetBox(A[2])))); Exit
    end;
  end;
  IsWindow := System.Copy(Name,1,6)='pmWnd.';
  Op := System.Copy(Name,Pos('.',Name)+1,MaxInt);
  case Op of
    'width','margin','lenght': Exit(Num(FontOf(A[0]).Measure(FormatArgs(A,1),Op)));
    'hline','vline','ellipse0','ellipse0f','offset','polyline0','polyline1',
    'grid','pattern','fill','bblt','dline','circle','circlef','ring','arc','arc3','trif',
    'dot','line','rect','frame','scroll','erase','write','xwrite','writech','print','xprint': ;
  else Exit(Windows.Call(Op,A)) end;
  if IsWindow then begin
    if not Windows.Surface(A[0],B.Map) then Exit;
  end else B.Map.Bind(A[0]);
  if Op='offset' then begin
    X:=A[1].V.N; Y:=A[2].V.N; I:=A[3].V.N;
    if (I<0) or (I>7) or not Odd(B.Map.Mask shr I) or
       (X<0) or (Y<0) or (X>=B.Map.W) or (Y>=B.Map.H) then raise EMxFault.Create('Bitmap offset');
    A[4].V.Put(Builtin('ADR',[B.Map.Planes[I].V.Item((B.Map.H-1-Y)*B.Map.Stride+X div 32)]));
    A[5].V.N:=X mod 32;
  end else if Op='erase' then B.Map.Clear
  else if (Op='polyline0') or (Op='polyline1') then begin
    B.Bind(A[1]);
    if Op='polyline0' then F:=DrawingWords(2) else F:=A[2];
    I:=2;
    while I+1<F.V.Count do begin
      B.Line(F.V.Item(I-2).V.N,F.V.Item(I-1).V.N,F.V.Item(I).V.N,F.V.Item(I+1).V.N);
      Inc(I,2);
    end;
  end
  else begin
    B.Bind(A[1]);
    X := A[2].V.N; Y := A[3].V.N;
    case Op of
      'hline': B.Line(X,Y,A[4].V.N,Y);
      'vline': B.Line(X,Y,X,A[4].V.N);
      'dline': begin
        Pattern:=Cardinal(A[6].V.N);
        B.Dash(X,Y,A[4].V.N,A[5].V.N,Pattern);
        A[6].V.N:=LongInt(Pattern);
      end;
      'circle','circlef': B.RoundShape(X,Y,A[4].V.N,Op='circlef',False,0,0,0,0);
      'arc': B.RoundShape(X,Y,A[8].V.N,False,True,A[4].V.N,A[5].V.N,A[6].V.N,A[7].V.N);
      'arc3': B.Arc3(X,Y,A[4].V.N,A[5].V.N,A[6].V.N,A[7].V.N);
      'ring': B.Ring(X,Y,A[4].V.N,A[5].V.N);
      'ellipse0','ellipse0f': B.Ellipse(X,Y,A[4].V.N,A[5].V.N,Op='ellipse0f');
      'trif': B.Triangle(X,Y,A[4].V.N,A[5].V.N,A[6].V.N,A[7].V.N);
      'grid': B.Tile(GetBox(A[2]),Y,A[4].V.N,nil);
      'pattern': B.Tile(GetBox(A[2]),Y,A[4].V.N,A[5]);
      'fill': B.Tile(GetBox(A[2]),Y,MaxInt,DrawingWords(4));
      'bblt': begin
        if IsWindow then begin
          if not Windows.Surface(A[4],Src.Map) then Exit;
        end else Src.Map.Bind(A[4]);
        Src.Bind(A[5]);
        B.Blit(X,Y,Src,GetBox(A[6]));
      end;
      'scroll': B.Scroll(X,Y);
      'dot': B.Dot(X,Y,B.Color);
      'line': B.Line(X,Y,A[4].V.N,A[5].V.N);
      'rect','frame': B.Rect(X,Y,A[4].V.N,A[5].V.N,Op='frame');
    else
      case Op of
        'print','xprint': S := FormatArgs(A,5);
        'writech': S := A[5].V.AsText;
      else S := System.Copy(A[5].V.AsText,A[6].V.N+1,A[7].V.N) end;
      I := B.Text(X,Y-FontOf(A[4]).Field('bline').V.N,FontOf(A[4]),S);
      if (Op='xwrite') or (Op='xprint') then Result := Num(I);
    end;
  end;
  if IsWindow then Windows.Changed(A[0],B.Map);
end;
