  { Offline netdrv adapter. One 512-byte sector per frame, with a source
    byte, destination byte and little-endian payload length. No host NIC. }
  procedure PrepareArc;
  var R: TXDRequest;
      Empty: TBytes;
  begin
    ArcBase:=0; ArcActive:=False; ArcWait:=0; ArcDelivered:=False; ArcReplied:=False;
    if (EntryName<>'ipecho') and (EntryName<>'pc') and (EntryName<>'pcn') then Exit;
    Empty:=nil; R:=Default(TXDRequest); R.Op:=rqGetSpec;
    if Task.Files.DoIO('/dev/arc0',R,Empty)<>K_ok then Exit;
    if R.DMode and xdWriteProtected<>0 then
      {$if defined(EX_RPI_BARE)}
      raise ECommandError.Create('arc0 read-only');
      {$elseif defined(ultibo)}
      raise ECommandError.Create('arc0 read-only: check C:\arc0.out and C:\arc0.out.part');
      {$else}
      raise ECommandError.Create('arc0 needs --save-device for replies');
      {$endif}
    { Reserve the procedure cell, input sector, two callback parameters
      and one output sector below the task stack. }
    ArcBase:=S; Inc(S,1+128+2+128)
  end;

  procedure ArcCall(K,N: Integer);
  var R: TXDRequest;
      W,Q,Node,Len,I,Saved,Dest: Integer;
      Status: Cardinal;
      Frame: array[0..511] of Byte;
  begin
    case N of
      3: begin { netdrv.open }
        Dest:=Addr(Pop);
        if PopText<>'arc0' then Trap('arc0 name');
        R:=Default(TXDRequest); R.Op:=rqRead; R.Len:=1;
        Status:=Task.Files.DoIO('/dev/arc0',R,Frame);
        if Status<>K_ok then begin Mem[Dest]:=GuestNil; Push(Status); Exit end;
        Len:=Frame[2]+256*Frame[3];
        if (Len<1) or (Len>508) then Trap('arc0 invalid frame length');
        System.Move(Frame,Mem[ArcBase+1],512);
        Mem[ArcBase]:=(6 shl 24) or (K+1);
        Mem[Dest]:=ArcBase; Push(K_ok)
      end;
      2: begin { netdrv.removedriver }
        if Pop<>ArcBase then Push(K_no_entry)
        else begin ArcActive:=False; Push(K_ok) end
      end;
      8: begin { tskEnv.become_ipr }
        { Deliver after installation in place of detaching the service.
          MX spills the first of six arguments below the call frame. }
        W:=ArcBase+1; Q:=ArcBase+129;
        Len:=Cardinal(Mem[W]) shr 16;
        Mem[Q]:=GuestNil;
        Saved:=S; Store(ArcHooks[5]);
        Push(Q); Push(GuestNil); Push(W); Push(4); Push(Len);
        GuestCallback(ArcHooks[0],5,0);
        S:=Saved;
        if Mem[Q]<>GuestNil then begin
          Push(ArcHooks[5]); Push(Q); GuestCallback(ArcHooks[1],2,0)
        end;
        ArcDelivered:=True
      end;
      6: begin { private DOIO token after the netdrv procedure table }
        W:=Addr(Pop); Addr(Int64(W)+3);
        case Mem[W] of
          1: begin
            Addr(Int64(W)+8);
            for I:=0 to 5 do ArcHooks[I]:=Mem[W+3+I];
            ArcActive:=True
          end;
          0: begin
            if not ArcActive then Trap('arc0 not installed');
            Node:=Addr(Mem[W+3]); Addr(Int64(Node)+5);
            Q:=ArcBase+129;
            R:=Default(TXDRequest); R.Op:=rqWrite; R.Len:=1;
            repeat
              Mem[Q]:=0; Mem[Q+1]:=508;
              Push(ArcHooks[5]); Push(Node); Push(Q); Push(Q+1);
              GuestCallback(ArcHooks[3],4,0);
              Len:=Mem[Q+1];
              if (Len<0) or (Len>508) then Trap('arc0 invalid reply size');
              FillChar(Mem[Q+2],512,0);
              Push(ArcHooks[5]); Push(Q+2); Push(4);
              GuestCallback(ArcHooks[2],3,0);
              System.Move(Mem[Q+2],Frame,512);
              Frame[0]:=Byte(Mem[ArcBase+1] shr 8); Frame[1]:=Byte(Mem[Node+3]);
              Frame[2]:=Byte(Len); Frame[3]:=Len shr 8;
              Status:=Task.Files.DoIO('/dev/arc0',R,Frame);
              if Status<>K_ok then Trap('arc0 reply write failed '+IntToStr(Status));
              Inc(R.Ofs);
              if R.Ofs>134 then Trap('arc0 reply exceeds 64 KiB')
            until Mem[Q]<>0;
            Push(ArcHooks[5]); Push(Node); Push(K_ok); GuestCallback(ArcHooks[4],3,0);
            ArcReplied:=True
          end
        else Trap('arc0 operation') end;
        Mem[W+1]:=K_ok; Push(K_ok)
      end
    end
  end;
