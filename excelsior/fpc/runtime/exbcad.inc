  { The static BCAD modules share a Kronos word-addressed screen. Keep the
    descriptor and its planes in guest memory, including the hidden rows. }
  procedure NativeScreen;
  var N,W,P,I,Q,First,Count: Integer; ErrorCode: Cardinal; Path: string;
  begin
    N:=NativeEntry;
    ErrorCode:=K_ok;
    case N of
      0: begin
        if not HasPedVideo then GraphCursor:=Globals[Find('pmCrs')];
        W:=Allocate(15); Mem[Global(4)]:=W;
        Mem[W]:=$49; Mem[W+1]:=$444D4224;
        Mem[W+2]:=480; Mem[W+3]:=360; Mem[W+4]:=4;
        Mem[W+7]:=16; Mem[W+8]:=1; Mem[W+9]:=1; Mem[W+10]:=1; Mem[W+11]:=4;
        P:=Allocate(48); if not HasPedVideo then GraphPalette:=P; Mem[W+12]:=P; Mem[W+13]:=15;
        for I:=0 to 15 do for Q:=0 to 2 do
          if I=8 then Mem[P+I*3+Q]:=1
          else Mem[P+I*3+Q]:=((I shr Q) and 1)*(2+Ord(I>8));
        P:=Allocate(14); if not HasPedVideo then GraphBitmap:=P; Mem[W+14]:=P;
        Mem[P]:=512; Mem[P+1]:=512; Mem[P+2]:=16;
        Mem[P+4]:=-1; Mem[P+5]:=15;
        { pmPUP scans all eight entries. Address zero is writable guest
          memory, so absent planes must carry the Kronos NIL value. }
        for I:=4 to 7 do Mem[P+6+I]:=GuestNil;
        for I:=0 to 3 do
          if HasPedVideo then Mem[P+6+I]:=$1F8000+I*$2000
          else Mem[P+6+I]:=Allocate(8192);
        Push(0);
      end;
      1: ;
      2,3: begin
        I:=Pop;
        if (I<0) or (I>511) then ErrorCode:=K_bad_parm
        else Mem[Mem[Global(4)]+N+3]:=I;
      end;
      4: begin
        Count:=Pop; First:=Pop; W:=Addr(Pop);
        if (First<0) or (Count<=0) or (Int64(First)+Count>16) or
           (First+Count-1>Mem[Addr(W+1)]) then ErrorCode:=K_bad_parm
        else begin
          P:=Mem[Mem[Global(4)]+12]; Q:=Mem[W];
          for I:=First*3 to (First+Count)*3-1 do Mem[P+I]:=Mem[Addr(Int64(Q)+I)];
        end;
      end;
      5,6: begin Pop; Pop; Pop; Pop; ErrorCode:=K_inv_op end;
      7: begin Pop; Pop; Pop; ErrorCode:=K_inv_op end;
      8: begin
        W:=Addr(Pop);
        if Pop=$444D4224 then Mem[W]:=Mem[Mem[Global(4)]+14] else ErrorCode:=K_unsuitable;
      end;
      9: begin
        Path:=PopText;
        if (Path<>'scr0') and (Path<>'/dev/scr0') then ErrorCode:=K_no_entry;
      end;
    else Trap('Screen private procedure') end;
    Mem[Global(2)]:=Ord(ErrorCode=K_ok);
    if ErrorCode<>K_ok then Mem[Global(3)]:=LongInt(ErrorCode);
    ReturnFrame;
  end;

  { Word offsets below follow bcBase.View, Context and bcObj.LAYER.
    Commands run in the original parameterless procedure frame. Calls
    back to MX use the exported procedure numbers from its definitions. }
  procedure NativeCAD(Action: TCADAction);
  type
    TVertex = array[0..2] of Single;
    TVertices = array of TVertex;
  var
    BaseID,ObjID,BaseG,ObjG,View,Model,Body,ContextPtr,XAxis,YAxis: Integer;
    Tolerance: Double;

    function ReadReal(P: Integer): Single;
    begin
      System.Move(Mem[Addr(P)],Result,4);
    end;

    function Vertex(P: Integer): TVertex;
    begin
      Addr(P); Addr(P+2);
      System.Move(Mem[P],Result,12);
    end;

    procedure PutVertex(P: Integer; const V: TVertex);
    begin
      Addr(P); Addr(P+2);
      System.Move(V,Mem[P],12);
    end;

    procedure CallCAD(ID,Number: Integer; const Args: array of Integer);
    var Arg: Integer;
    begin
      for Arg in Args do Push(Arg);
      GuestCallback((Number shl 24) or (ID+1),Length(Args),0);
    end;

    procedure ResizeArray(Desc,Count,Width: Integer);
    var Err: Integer;
    begin
      Push(Desc); Push(Desc+1); Push(Count); Push(Width);
      Err:=ResizeGuest(UserArea,3,True);
      if Err<>K_ok then Trap('BCAD array resize '+IntToStr(Err));
    end;

    function Point(const Prompt: RawByteString; out V: TVertex): Boolean;
    var Saved,Text,Dest: Integer;
    begin
      Saved:=S;
      Text:=Reserve(Length(Prompt) div 4+1);
      System.Move(Prompt[1],Mem[Text],Length(Prompt));
      PByte(@Mem[Text])[Length(Prompt)]:=0;
      Dest:=Reserve(3);
      Push(Text); Push(Length(Prompt));
      Push((8 shl 24) or (BaseID+1));  { marker }
      Push(Mem[BaseG+23]);             { null_monitor }
      Push(Dest);
      GuestCallback((28 shl 24) or (BaseID+1),5,1);
      Result:=not Finished and (Pop<>0);
      if Result then V:=Vertex(Dest);
      S:=Saved;
    end;

    function Distance(const A,B: TVertex): Double;
    begin
      Result:=Sqrt(Sqr(A[XAxis]-B[XAxis])+Sqr(A[YAxis]-B[YAxis]));
    end;

    function SegmentDistance(const P,A,B: TVertex): Double;
    var DX,DY,T,Den: Double;
    begin
      DX:=B[XAxis]-A[XAxis]; DY:=B[YAxis]-A[YAxis];
      Den:=DX*DX+DY*DY;
      if Den=0 then Exit(Distance(P,A));
      T:=((P[XAxis]-A[XAxis])*DX+(P[YAxis]-A[YAxis])*DY)/Den;
      if T<=0 then Exit(Distance(P,A));
      if T>=1 then Exit(Distance(P,B));
      Result:=Sqrt(Sqr(P[XAxis]-A[XAxis]-T*DX)+Sqr(P[YAxis]-A[YAxis]-T*DY));
    end;

    procedure EditVertex;
    var Node,Pln,N,I,Index,DraftID,Pattern,Style: Integer; Closed,WasSpline: Boolean;
        Vertices: TVertices; Pick,TargetPoint: TVertex; Best,D: Double;
    begin
      if Mem[ObjG+19]<>0 then Exit;
      Node:=Addr(Mem[Addr(Mem[ObjG+18])]);
      Pln:=Node+2;
      N:=Mem[Addr(Pln+1)]+1;
      if (N<2) or (N>Length(Mem) div 3) then Exit;
      SetLength(Vertices,N);
      for I:=0 to N-1 do Vertices[I]:=Vertex(Mem[Pln]+3*I);
      Closed:=(N>2) and (Distance(Vertices[0],Vertices[N-1])=0);
      if Action=cadInsert then begin
        if not Point('Pick segment:',Pick) then Exit;
      end else if not Point('Pick vertex:',Pick) then Exit;
      Best:=Tolerance; Index:=-1;
      for I:=0 to N-1 do begin
        if Action=cadInsert then begin
          if I=N-1 then Break;
          D:=SegmentDistance(Pick,Vertices[I],Vertices[I+1]);
        end else D:=Distance(Pick,Vertices[I]);
        if (D<=Best) and ((Index<0) or (D<Best)) then begin
          Index:=I; Best:=D;
        end;
      end;
      if Index<0 then Exit;
      if Action=cadDelete then begin
        if (N<=2) or (Closed and (N<=4)) then Exit;
        System.Delete(Vertices,Index,1);
      end else begin
        if not Point('New vertex:',TargetPoint) then Exit;
        if Action=cadMove then Vertices[Index]:=TargetPoint
        else System.Insert(TargetPoint,Vertices,Index+1);
      end;
      N:=Length(Vertices);
      if Closed then Vertices[N-1]:=Vertices[0];
      for I:=1 to N-1 do
        if Distance(Vertices[I-1],Vertices[I])=0 then Exit;
      WasSpline:=Mem[Pln+4]=1;
      ResizeArray(Pln,N,12);
      for I:=0 to N-1 do PutVertex(Mem[Pln]+3*I,Vertices[I]);
      CallCAD(ObjID,12,[Pln+2]);           { pdispose }
      Mem[Pln+4]:=0;
      if WasSpline and (N>2) then CallCAD(Current,89,[])  { spline_pln }
      else begin
        Style:=Mem[Pln+5];
        if Style in [1..4] then begin
          DraftID:=Find('bcDraft');
          Pattern:=Mem[Globals[DraftID]+12]+2*Style;
          if Mem[Addr(Pattern+1)]>0 then CallCAD(DraftID,8,[Pln,Pattern,Pln+2]);
        end;
      end;
      CallCAD(ObjID,40,[Pln,Node+9]);     { clp_pln }
      CallCAD(BaseID,17,[Model,Pln]);     { extr_pln }
      CallCAD(BaseID,57,[]);              { mrefresh }
    end;

    { The middle point of a three-point arc identifies the visible side
      of its chord. Reject picks on the complementary arc. }
    function ArcCentre(Node: Integer; const Pick: TVertex; out Centre: TVertex): Boolean;
    var A,B,C: TVertex; BX,BY,CX,CY,Det,U,V: Double;
    begin
      A:=Vertex(Node+2); B:=Vertex(Node+5); C:=Vertex(Node+8);
      BX:=B[XAxis]-A[XAxis]; BY:=B[YAxis]-A[YAxis];
      CX:=C[XAxis]-A[XAxis]; CY:=C[YAxis]-A[YAxis];
      Det:=2*(BX*CY-BY*CX);
      if Abs(Det)<1E-12 then Exit(False);
      if Det*((Pick[XAxis]-A[XAxis])*CY-(Pick[YAxis]-A[YAxis])*CX)<0 then
        Exit(False);
      U:=BX*BX+BY*BY; V:=CX*CX+CY*CY;
      Centre:=A;
      Centre[XAxis]:=A[XAxis]+(U*CY-V*BY)/Det;
      Centre[YAxis]:=A[YAxis]+(BX*V-CX*U)/Det;
      Result:=True;
    end;

    function FindRoundObject(const Pick: TVertex; out Centre: TVertex; out Radius: Double): Boolean;
    var Layer,Kind,First,Node,I,Remaining: Integer; C: TVertex; R,D,Best: Double;
    begin
      Result:=False; Best:=Tolerance;
      for I:=0 to Mem[Body+1] do begin
        if (I>Mem[ContextPtr+17]) or (Mem[Addr(Mem[ContextPtr+16]+I)]=0) then Continue;
        Layer:=Addr(Mem[Addr(Mem[Body]+I)]);
        for Kind:=5 to 6 do begin
          First:=Mem[Addr(Layer+Kind)];
          if First=GuestNil then Continue;
          Node:=First; Remaining:=Length(Mem);
          repeat
            Addr(Node); Dec(Remaining);
            if Remaining=0 then Trap('BCAD invalid object list');
            R:=0;
            if Kind=5 then begin
              C:=Vertex(Node+2); R:=ReadReal(Node+5);
            end else if ArcCentre(Node,Pick,C) then R:=Distance(C,Vertex(Node+2));
            if R>0 then begin
              D:=Abs(Distance(Pick,C)-R);
              if D<=Best then begin
                Best:=D; Centre:=C; Radius:=R; Result:=True;
              end;
            end;
            Node:=Mem[Node];
          until Node=First;
        end;
      end;
    end;

    procedure RadialDimension;
    var Pick,Centre,Caption,Tip,Opposite: TVertex;
        Radius,Dist,DX,DY,ArrowSize: Double;
        Group,Txt,Count,I: Integer;
        LabelText: RawByteString;
        Diameter: Boolean;

      function Offset(const Origin: TVertex; Along,Across: Double): TVertex;
      begin
        Result:=Origin;
        Result[XAxis]:=Origin[XAxis]+Along*DX-Across*DY;
        Result[YAxis]:=Origin[YAxis]+Along*DY+Across*DX;
      end;

      procedure Empty(P: Integer);
      begin
        Mem[P]:=GuestNil; Mem[P+1]:=-1;
      end;

      procedure Line(const A,B: TVertex);
      var P: Integer;
      begin
        P:=Mem[Group]+Count*10; Inc(Count);
        PutVertex(P,A); PutVertex(P+3,B);
        Empty(P+6); Mem[P+8]:=0; Mem[P+9]:=Mem[G+7];
      end;

      procedure Arrow(const AtPoint: TVertex; Direction: Integer);
      begin
        Line(AtPoint,Offset(AtPoint,Direction*ArrowSize, ArrowSize*0.27));
        Line(AtPoint,Offset(AtPoint,Direction*ArrowSize,-ArrowSize*0.27));
      end;

    begin
      if not Point('Pick circle or arc:',Pick) then Exit;
      if not FindRoundObject(Pick,Centre,Radius) then Exit;
      Dist:=Distance(Pick,Centre);
      if Dist=0 then Exit;
      DX:=(Pick[XAxis]-Centre[XAxis])/Dist;
      DY:=(Pick[YAxis]-Centre[YAxis])/Dist;
      if not Point('Text position:',Caption) then Exit;
      Diameter:=Action=cadDiameter;
      Tip:=Offset(Centre,Radius,0);
      if Diameter then begin
        Opposite:=Offset(Centre,-Radius,0);
        LabelText:='D'+FormatFloat('0.###',2*Radius);
      end else begin
        Opposite:=Centre;
        LabelText:='R'+FormatFloat('0.###',Radius);
      end;
      ArrowSize:=ReadReal(G+6);
      if ArrowSize>Radius/2 then ArrowSize:=Radius/2;
      { bcDef.Group contains seven dynamic arrays. new_group deep copies
        them, so dispose the temporary group after rendering the label. }
      Group:=Reserve(14);
      for I:=0 to 6 do Empty(Group+2*I);
      ResizeArray(Group,4+2*Ord(Diameter),40);
      Count:=0;
      Line(Opposite,Tip); Line(Tip,Caption);
      Arrow(Tip,-1);
      if Diameter then Arrow(Opposite,1);
      ResizeArray(Group+10,1,48);
      Txt:=Mem[Group+10];
      Empty(Txt); Empty(Txt+2);
      ResizeArray(Txt,Length(LabelText)+1,1);
      System.Move(LabelText[1],Mem[Mem[Txt]],Length(LabelText));
      PutVertex(Txt+4,Caption);
      Mem[Txt+7]:=Mem[G+3]; Mem[Txt+8]:=Mem[G+2];
      Mem[Txt+9]:=0; Mem[Txt+10]:=Mem[G+4]; Mem[Txt+11]:=Mem[G+8];
      CallCAD(BaseID,31,[Mem[G+9],Txt]);          { make_str }
      CallCAD(ObjID,10,[Body,Group,Mem[ContextPtr+18]]);
      CallCAD(BaseID,23,[Model,Group]);           { extr_grp }
      CallCAD(ObjID,21,[Group]);                 { dispose_grp }
      CallCAD(BaseID,57,[]);
    end;

  begin
    BaseID:=Find('bcBase'); ObjID:=Find('bcObj');
    BaseG:=Globals[BaseID]; ObjG:=Globals[ObjID];
    View:=Addr(Mem[BaseG+14]);
    Model:=Addr(Mem[View+16]); Body:=Addr(Mem[Model+72]);
    ContextPtr:=Addr(Mem[View+17]);
    XAxis:=Mem[View]; YAxis:=Mem[View+1];
    Tolerance:=3.0/ReadReal(View+5);
    if Action in [cadMove,cadInsert,cadDelete] then EditVertex else RadialDimension;
    if not Finished then ReturnFrame;
  end;
