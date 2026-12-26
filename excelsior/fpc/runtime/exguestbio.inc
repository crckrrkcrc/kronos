  { Dynamic .cod programs use word-sized handles. 0 and 1 are stdio,
    2 is the existing fsWalk node, 3 is BIO.cd. Keep host objects private. }
  procedure GuestBIO(N: Integer);
  const Attrs: array[0..6] of TWalkAttr =
    (attr_links,attr_inode,attr_ctime,attr_wtime,attr_gid,attr_uid,attr_pro);
  var F: TExBIO;
      Found: string;
      Bits: Cardinal;
      AttrMode: TExBits;
      Data: TBytes;
      Path,Mode: UTF8String;
      H,D,W,Last,Count,U,V: Integer;
    function Stream(Id: Integer): TExBIO;
    begin
      if (Id=0) then Result:=IO.Input
      else if Id=1 then Result:=IO.Output
      else if (Id>=4) and (Id-4<Length(OpenFiles)) then Result:=OpenFiles[Id-4]
      else Result:=nil;
      if Result=nil then Trap('invalid BIO handle')
    end;
  begin
    BioError:=K_ok;
    case N of
      60,62: begin
        Path:=DecodePath(PopText); D:=Addr(Pop);
        H:=Length(GuestPaths);
        if H>=4096 then Trap('BIO path list limit');
        SetLength(GuestPaths,H+1);
        GuestPaths[H]:=TExPaths.Create(Task.Files);
        if N=62 then BioError:=GuestPaths[H].GetPaths(Task.Env,Path)
        else GuestPaths[H].OpenPaths(Path);
        if BioError=K_ok then Mem[D]:=H
        else begin FreeAndNil(GuestPaths[H]); Mem[D]:=0 end
      end;
      61: begin
        D:=Addr(Pop); H:=Mem[D];
        if (H<0) or (H>=Length(GuestPaths)) or (GuestPaths[H]=nil) then BioError:=K_bad_desc
        else begin
          if H>1 then FreeAndNil(GuestPaths[H]);
          Mem[D]:=0
        end
      end;
      1,46,63: begin
        Mode:=DecodePath(PopText); Path:=DecodePath(PopText);
        if N=46 then begin
          D:=Addr(Pop);
          H:=Mem[Addr(S-1)];
          if H=1 then begin
            Host.OpenNode(Dir,Node,EncodePath(Path),Mode);
            Mem[D]:=2; PutText(ErrName,255,EncodePath(Path));
            BioError:=Host.Error; Exit
          end;
          if (H<4) or not Stream(H).IsDirectory then Trap('invalid BIO directory');
          Path:=IncludeTrailingPathDelimiter(Stream(H).FileName)+Path
        end else D:=Addr(Pop);
        PutText(ErrName,255,EncodePath(Path));
        if N=63 then begin
          U:=Mem[Addr(S-1)];
          if (U<0) or (U>=Length(GuestPaths)) or (GuestPaths[U]=nil) then begin
            Mem[D]:=GuestNil; BioError:=K_bad_desc; Exit
          end
        end;
        H:=0;
        while (H<Length(OpenFiles)) and (OpenFiles[H]<>nil) do Inc(H);
        if H>=1024 then Trap('BIO handle limit');
        if H=Length(OpenFiles) then SetLength(OpenFiles,H+1);
        F:=TExBIO.Create(Task.Files);
        OpenFiles[H]:=F;
        if N=63 then BioError:=GuestPaths[U].Lookup(F,Path,Mode,Found)
        else if Mode='' then begin
          BioError:=F.OpenDirectory(Path);
          if BioError<>K_ok then BioError:=F.Open(Path,'r')
        end else BioError:=F.Open(Path,Mode);
        if (BioError=K_is_dir) and (Mode='r') then BioError:=F.OpenDirectory(Path);
        if BioError=K_ok then Mem[D]:=H+4
        else begin Mem[D]:=GuestNil; FreeAndNil(OpenFiles[H]) end
      end;
      3,4: begin
        D:=Addr(Pop); H:=Mem[D];
        if H=2 then begin Host.CloseNode(Node); BioError:=Host.Error end
        else begin
          if H<4 then Trap('invalid BIO close');
          F:=Stream(H);
          if N=3 then BioError:=F.Close;
          FreeAndNil(OpenFiles[H-4])
        end;
        Mem[D]:=GuestNil
      end;
      8: begin
        H:=Pop; Path:=DecodePath(PopText);
        PutText(ErrName,255,EncodePath(Path));
        BioError:=Task.Files.MakeDir(Path,H<>0,$FA0)
      end;
      16: begin V:=Pop; U:=Pop; BioError:=Stream(Pop).Seek(U,V) end;
      18,22: begin
        H:=Pop;
        if H=2 then begin
          if N=18 then Push(Host.NodeSize(Node)) else Push(Integer(Host.NodeKind(Node)));
          BioError:=Host.Error
        end else if N=18 then Push(Stream(H).Eof) else Push(Integer(Stream(H).Kind))
      end;
      24: begin
        D:=Addr(Pop); U:=Pop; H:=Pop;
        if H=2 then begin
          if (U<0) or (U>High(Attrs)) then Trap('unknown attribute');
          if Attrs[U]=attr_pro then begin
            Host.GetAttr(Node,attr_pro,AttrMode);
            Mem[D]:=Integer(AttrMode)
          end else Host.GetAttr(Node,Attrs[U],Mem[D]);
          BioError:=Host.Error
        end else begin
          BioError:=Stream(H).GetAttr(U,Bits);
          if BioError=K_ok then Mem[D]:=LongInt(Bits)
        end
      end;
      26: begin
        V:=Addr(Pop); U:=Addr(Pop); H:=Pop;
        if H=3 then begin
          F:=TExBIO.Create(Task.Files);
          try
            BioError:=F.OpenDirectory('.');
            if BioError=K_ok then BioError:=F.DiskUsage(Mem[U],Mem[V])
          finally F.Free end
        end else BioError:=Stream(H).DiskUsage(Mem[U],Mem[V])
      end;
      55: begin
        Last:=Pop; W:=Pop; V:=Pop; D:=Pop;
        Path:=DecodePath(TextAt(D,V+1));
        PutText(W,Last,EncodePath(ExtractFileName(Path)));
        PutText(D,V,EncodePath(ExtractFileDir(Path)))
      end;
      34,35: begin
        BioCount:=0; Count:=Pop; Last:=Pop; W:=Pop; H:=Pop;
        if (Count<0) or (Count>(Int64(Last)+1)*4) then Trap('BIO array bounds');
        if Count=0 then Exit;
        ByteIndex(W,Count-1);
        SetLength(Data,Count);
        if N=34 then begin
          F:=Stream(H); BioError:=F.Read(Data,Count);
          BioCount:=F.IoLen;
          if F.IoLen>0 then System.Move(Data[0],Mem[W],F.IoLen)
        end else begin
          System.Move(Mem[W],Data[0],Count);
          if H=1 then begin
            Inc(OutputBytes,Count);
            if OutputBytes>8388608 then Trap('output limit');
            IO.WriteBytes(Data,Count); BioCount:=Count
          end else begin
            F:=Stream(H); BioError:=F.Write(Data,Count); BioCount:=F.IoLen
          end
        end
      end
    else Trap('unsupported BIO procedure') end
  end;
