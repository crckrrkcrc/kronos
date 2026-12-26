    procedure WordMaker;
    var Path: UTF8String;
        Handle: TExHandle;
        Entries: ExFileTypes.TDirectory;
        Backup,Copied: Boolean;
        Code: Cardinal;
        F: Integer;
    begin
      case N of
        1: begin
          { Reserve the original editor's two-ended arena outside its stack. }
          Push(Allocate(131072))
        end;
        2: begin
          A:=Pop;
          if (A in [97..122]) then Dec(A,32)
          else if A in [$c0..$df] then Inc(A,32)
          else if A=$a3 then A:=$b3;
          Push(A)
        end;
        3: Push(Pop-Ord('0'));
        4: Push(Ord(Pop in [48..57]));
        5: ReadLine;
        6: begin
          Backup:=Pop<>0;
          Path:=DecodePath(PopText); F:=Pop;
          if (F<0) or (F>=Length(LegacyFiles)) or not LegacyFiles[F].Pending then
            Trap('invalid WordMaker output stream');
          with LegacyFiles[F] do begin
            Code:=Task.Files.CreateData(Path,Data,Length(Data));
            if Code=K_duplicate then begin
              Code:=K_ok;
              if Backup then Code:=Task.Files.CopyFile(Path,Path+'.b',[coVerify],-1,Copied);
              if Code=K_ok then Code:=Task.Files.OpenWriter(Path,Handle);
              if Code=K_ok then
                try Code:=Task.Files.Rewrite(Handle,Data,Length(Data))
                finally Task.Files.Close(Handle) end
            end
          end;
          Push(Ord(Code<>K_ok))
        end;
        7: Push(Ord(Task.Files.Unlink(DecodePath(PopText))<>K_ok));
        8: begin
          Buffer; A:=Pop; Path:=DecodePath(PopText);
          Code:=Task.Files.OpenDir(Path,Handle);
          if Code=K_ok then
            try Code:=Task.Files.ReadDir(Handle,Entries)
            finally Task.Files.Close(Handle) end;
          if (Code<>K_ok) or (A<0) then Push(-1)
          else if A>=Length(Entries) then Push(0)
          else begin PutText(W,H,EncodePath(Entries[A].Name)); Push(1) end
        end;
      else Trap('unknown WordMaker service') end
    end;
