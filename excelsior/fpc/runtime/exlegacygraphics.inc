    {$ifndef EX_RPI_BARE}
    procedure ModelIndex;
    var Obj,Tag,Slot,J,Sum: Integer;
        Key: RawByteString;
    begin
      if N=1 then begin
        Pop; FillDWord(IndexObjects,Length(IndexObjects),GuestNil); IndexCount:=0;
        Exit
      end;
      { In these four Model.d layouts the tag is the low byte of Info
        and the fixed 16-byte name follows the eleven-word union. }
      if N=2 then begin
        Obj:=Addr(Pop); Tag:=Mem[Obj] and 255;
        Key:=TextAt(Addr(Int64(Obj)+11),16);
        if IndexCount>=High(IndexObjects)*3 div 4 then Trap('cdsHash capacity')
      end else begin Tag:=Pop; Key:=PopText end;
      Sum:=0;
      for J:=1 to Length(Key) do Inc(Sum,Ord(Key[J])+Ord(Odd(Ord(Key[J])*(J-1))));
      Slot:=((Sum*8) xor (Sum div 32)) mod Length(IndexObjects);
      while IndexObjects[Slot]<>GuestNil do begin
        J:=IndexObjects[Slot];
        if ((Mem[J] and 255)=Tag) and (TextAt(J+11,16)=Key) then Break;
        Slot:=(Slot+1) mod Length(IndexObjects)
      end;
      if N=2 then begin
        if IndexObjects[Slot]=GuestNil then Inc(IndexCount);
        IndexObjects[Slot]:=Obj
      end else Push(IndexObjects[Slot])
    end;
    {$endif}

    procedure Video;
    var X,Y,Ux,V,Base,Size,Layer,J,MM: Integer;
      procedure Coordinates;
      begin V:=Pop; Ux:=Pop; Y:=Pop; X:=Pop end;
      function Map(Value,Origin,Scale: Integer): Integer;
      var T: Int64;
      begin
        if Scale<1 then Trap('invalid drawing scale');
        T:=(Int64(Value)-Origin) div Scale;
        if (T<Low(Integer)) or (T>High(Integer)) then Trap('drawing coordinate');
        Result:=T
      end;
    begin
      if LegacyVideo=nil then LegacyVideo:=TLegacyVideo.Create;
      Base:=Globals[Find(Name)];
      if Name='@Video' then begin
        case N of
          2: begin J:=Pop; if J in [0..3] then Mem[Base+6]:=J end;
          3: begin J:=Pop; if J in [0..2] then Mem[Base+7]:=J end;
          5: LegacyVideo.Fill(Pop);
          6,7,10: begin
            LegacyVideo.Color:=Mem[Base+6] and 3;
            LegacyVideo.Mode:=Mem[Base+7];
            if N=7 then begin Y:=Pop; X:=Pop; Ux:=X; V:=Y end else Coordinates;
            if N=10 then LegacyVideo.Rect(X,Y,Ux,V) else LegacyVideo.Line(X,Y,Ux,V)
          end;
          8: begin
            Size:=Pop; Y:=Pop; X:=Pop;
            LegacyVideo.Color:=Mem[Base+6] and 3;
            LegacyVideo.Mode:=Mem[Base+7];
            LegacyVideo.Circle(X,Y,Size)
          end;
          11: begin
            Pop; Y:=Pop; X:=Pop;
            LegacyVideo.Mode:=0; LegacyVideo.Color:=3;
            LegacyVideo.Line(X-5,Y,X+5,Y);
            LegacyVideo.Line(X,Y-5,X,Y-1);
            LegacyVideo.Line(X,Y+1,X,Y+5)
          end;
          16: begin
            Text:=FormatArgs;
            J:=Mem[Addr(S-1)];
            if J in [0..3] then LegacyVideo.Rows[J]:=Text
          end;
        else Trap('legacy video slot') end;
        Exit
      end;
      case N of
        2: begin
          Y:=Pop; X:=Pop; Size:=Pop;
          if (Size<1) or (Size>High(Integer) div 400) then Trap('invalid viewport');
          Mem[Base+2]:=Size; Mem[Base+3]:=Size*2;
          Mem[Base+4]:=X; Mem[Base+5]:=Y;
          Mem[Base+6]:=X-400*Size; Mem[Base+7]:=X+399*Size;
          Mem[Base+8]:=Y-300*Size; Mem[Base+9]:=Y+202*Size;
          LegacyVideo.Fill(0)
        end;
        4: for J:=3 downto 0 do LegacyVideo.Cursor[J]:=Pop;
        5: begin
          Text:=PopText; J:=Pop;
          if not (J in [0..3]) then Trap('legacy text row');
          LegacyVideo.Rows[J]:=Text
        end;
        6,7: begin
          if Name='@PedSeg' then begin
            Layer:=Pop; Size:=Pop; V:=Pop; Ux:=Pop; Y:=Pop; X:=Mem[Addr(S-1)]
          end else begin
            { ModelMisc belongs to the caller's archive namespace. }
            MM:=-1;
            for J:=0 to High(M.Imports) do
              if Modules[M.Imports[J].Target].Name='ModelMisc' then MM:=M.Imports[J].Target;
            if MM<0 then Trap('no ModelMisc for track');
            X:=ExternalWord(MM,2); Ux:=ExternalWord(MM,3);
            Y:=ExternalWord(MM,4); V:=ExternalWord(MM,5);
            Size:=ExternalWord(MM,6); Layer:=ExternalWord(MM,8)
          end;
          LegacyVideo.Track(Map(X,Mem[Base+6],Mem[Base+2]),Map(Y,Mem[Base+8],Mem[Base+3]),
            Map(Ux,Mem[Base+6],Mem[Base+2]),Map(V,Mem[Base+8],Mem[Base+3]),
            Map(Size,0,Mem[Base+2]),Layer,N=7)
        end
      else Trap('legacy PCB slot') end
    end;

    { PED .bmp is a five-word window header followed by a block-aligned
      monochrome raster. Publish a portable bitmap in the guest directory. }
    procedure PrintWindow;
    var Stem,Header: RawByteString; Raster,PBM: TBytes; F: TExBIO;
        Size,Width,Height,Pitch,Row,X,Y,BitIndex,I: Integer; Code: Cardinal;
        Bounds: array[0..4] of LongInt;
    begin
      Stem:=DecodePath(PopText);
      F:=TExBIO.Create(Task.Files);
      try
        Code:=F.Open(Stem+'.bmp','r');
        if Code<>K_ok then Trap(FileDiagnostic(Code,Stem+'.bmp'));
        Size:=F.Eof;
        if (Size<4096) or (Size>16777216) then Trap('invalid PED raster length');
        SetLength(Raster,Size);
        if (F.Read(Raster,Size)<>K_ok) or (F.IoLen<>Size) then Trap('short PED raster')
      finally F.Free end;
      System.Move(Raster[0],Bounds,SizeOf(Bounds));
      Width:=Bounds[2]-Bounds[1]+1; Height:=Bounds[4]-Bounds[3]+1;
      if (Width<1) or (Height<1) or (Width>32768) or (Height>32768)
         or (Bounds[0]<>(Size-4096) div 4) then Trap('invalid PED raster dimensions');
      Pitch:=Width;
      if Bounds[0]=((Width+31) div 32)*Height then Pitch:=((Width+31) div 32)*32
      else if Bounds[0]<>Width*Height div 32+1 then Trap('invalid PED raster stride');
      Header:='P4'#10+IntToStr(Width)+' '+IntToStr(Height)+#10;
      Row:=(Width+7) div 8;
      SetLength(PBM,Length(Header)+Row*Height);
      System.Move(Header[1],PBM[0],Length(Header));
      for Y:=0 to Height-1 do begin
        for X:=0 to Width-1 do begin
          BitIndex:=(Height-1-Y)*Pitch+X;
          if Raster[4096+BitIndex div 8] and (1 shl (BitIndex and 7))=0 then Continue;
          I:=Length(Header)+Y*Row+X div 8;
          PBM[I]:=PBM[I] or ($80 shr (X and 7))
        end;
        ExCheckpoint
      end;
      Code:=Task.Files.CreateData(Stem+'.pbm',PBM,Length(PBM));
      if Code<>K_ok then Trap(FileDiagnostic(Code,Stem+'.pbm'));
      LegacyEmit(Stem+'.pbm'#10)
    end;
