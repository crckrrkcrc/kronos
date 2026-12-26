  { LabtamVDU.d exposes two arrays of 300 rows of 25 words. The process
    keeps the drawing planes in guest RAM instead of loading 8086 firmware.
    Updates are synchronous. The optional SDL host reads the same planes. }
  procedure HostedLabtam;
  const PlaneWords=25*300;
  var P,Ctl,Layer,X,Y,W,H: Integer;
  begin
    case NativeEntry of
      0: begin
        P:=Mem[Global(2)];
        Addr(P); Addr(Int64(P)+1);
        Mem[P]:=Allocate(PlaneWords);
        Mem[P+1]:=Allocate(PlaneWords);
        GraphBitmap:=Allocate(8);
        Mem[GraphBitmap]:=800; Mem[GraphBitmap+1]:=300; Mem[GraphBitmap+2]:=25;
        Mem[GraphBitmap+6]:=Mem[P]; Mem[GraphBitmap+7]:=Mem[P+1];
        Mem[Global(3)]:=Allocate(4);
        Mem[Global(7)]:=1; Mem[Global(8)]:=1;
        Push(0)
      end;
      1: Mem[Global(8)]:=Pop;
      2: Mem[Global(7)]:=1;
      3: begin Mem[Global(7)]:=0; Mem[Global(8)]:=0 end;
      4: Push(Mem[Global(7)]);
      5: begin
        H:=Pop; W:=Pop; Y:=Pop; X:=Pop; Layer:=Pop;
        if Mem[Global(8)]=0 then begin
          if not (Layer in [0,1]) or (X<0) or (Y<0) or (W<=0) or (H<=0) or
             (Int64(X)+W>800) or (Int64(Y)+H>300) then Trap('invalid Labtam rectangle');
          Ctl:=Addr(Mem[Global(3)]); Addr(Int64(Ctl)+3);
          Mem[Ctl+1]:=(W+31) div 16; Mem[Ctl+2]:=H;
          Mem[Ctl+3]:=Layer*$8000+Y*100+(X div 16)*2;
          Mem[Ctl]:=0
        end
      end;
      6: Mem[Addr(Mem[Global(3)])]:=0;
      7: Push(Ord(Mem[Addr(Mem[Global(3)])]=0));
    else Trap('private LabtamVDU entry') end;
    ReturnFrame
  end;
