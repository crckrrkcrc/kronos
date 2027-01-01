  type
    TLineItem=record
      Name:array[0..255] of AnsiChar;
      Attr,Size,First,Date,Time:Integer;
      Marked:Boolean
    end;
    TWindow=record
      Folder:array[0..1023] of AnsiChar;
      Entries:array[0..255] of TLineItem;
      Last,Cursor,Start:Integer
    end;
  var
    Windows:array[0..1] of TWindow;
    Side:Integer;
    Hidden,ShowTime:Boolean;

  procedure Collect(const Item:TDirItem; const Raw:TEntry);
  var I:Integer;
  begin
    with Windows[0] do begin
      if Equal(@Item.Name,'.') or Equal(@Item.Name,'..') then Exit;
      if not Hidden and (Item.Attr and 6<>0) then Exit;
      if Last=High(Entries) then Error('FAT directory too large');
      Inc(Last);
      with Entries[Last] do begin
        for I:=0 to Span(@Item.Name) do Name[I]:=Item.Name[I];
        Attr:=Item.Attr; First:=Item.First; Size:=Item.Size;
        Time:=GetWord(@Raw[22]); Date:=GetWord(@Raw[24]); Marked:=False
      end
    end
  end;
