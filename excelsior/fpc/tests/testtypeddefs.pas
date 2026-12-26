program TestTypedDefs;
{$mode objfpc}{$H+}{$C+}
uses SysUtils, ExTypedBase, ExTypedabcBuf, ExTypedPointsHeap, ExTypedVectors, ExTypedinCmd;

type
  TStringsTree = class(ExTypedabcBuf.TModule)
    Seen: RawByteString;
    Count: Integer;
    function Visit(const S: array of AnsiChar): Boolean;
    procedure Host_Heap_OnOverflow(Mode: Boolean); override;
    procedure Host_Heap_ALLOCATE_Mx_tree(var P: Mx_tree; Words: LongInt); override;
    procedure Host_Heap_DEALLOCATE_Mx_tree(var P: Mx_tree; Words: LongInt); override;
  end;
  TVectors = class(ExTypedVectors.TModule)
    function Host_realMath_sqrt(X: Single): Single; override;
  end;
  TPoints = class(ExTypedPointsHeap.TModule)
    Extra: Mx_Points_Point;
    Count: Integer;
    procedure Host_cdsHeap_Allocate_Mx_Points_pPoint(var P: Mx_Points_pPoint;
                                                     Words: LongInt); override;
  end;

function TStringsTree.Visit(const S: array of AnsiChar): Boolean;
begin
  Seen := Seen + BufferText(S);
  Result := False;
end;

procedure TStringsTree.Host_Heap_OnOverflow(Mode: Boolean);
begin Assert(Mode) end;

procedure TStringsTree.Host_Heap_ALLOCATE_Mx_tree(var P: Mx_tree; Words: LongInt);
begin
  Assert(Words*4=SizeOf(P^));
  New(P);
  Inc(Count);
end;

procedure TStringsTree.Host_Heap_DEALLOCATE_Mx_tree(var P: Mx_tree; Words: LongInt);
begin
  Assert(Words*4=SizeOf(P^));
  Dispose(P);
  Dec(Count);
end;

function TVectors.Host_realMath_sqrt(X: Single): Single;
begin Result := Sqrt(X) end;

procedure TPoints.Host_cdsHeap_Allocate_Mx_Points_pPoint(var P: Mx_Points_pPoint;
                                                        Words: LongInt);
begin
  Assert(Words*4=SizeOf(P^));
  Inc(Count);
  P := @Extra;
end;

var
  Objects: array[0..500] of Mx_Points_pPoint;
  I: Integer;
  S: TName16;
  V, R: Mx_VECTOR;
  Matrix: Mx_MATRIX;
begin
  with TStringsTree.Create do try
    Initialize;
    S := Name16('B'); Assert(p_PutString(S)=1);
    S := Name16('A'); Assert(p_PutString(S)=1);
    S := Name16('C'); Assert(p_PutString(S)=1);
    Assert((p_PutString(S)=1) and (Count=3));
    p_ShowBuffer(@Visit);
    Assert(Seen='ABC');
    for I := 0 to 2 do begin
      Assert(p_GetString(S)=1);
      Assert(BufferText(S)=AnsiChar(65+I));
    end;
    Assert((Count=0) and (p_GetString(S)=-$104));
  finally Free end;
  with TVectors.Create do try
    Initialize;
    V[0] := 3; V[1] := 4; V[2] := 0;
    Assert(p_len(V)=5);
    p_MxM(Matrix,v_E,v_E);
    p_VxM(R,V,Matrix);
    Assert(p_equal(R,V));
    p_normal(R);
    Assert(Abs(p_len(R)-1)<0.00001);
  finally Free end;
  with TPoints.Create do try
    Initialize;
    for I := 0 to 500 do p_Allocate(Objects[I]);
    Assert((Count=1) and (Objects[0]=@v_Wsp[499]) and (Objects[500]=@Extra));
    for I := 0 to 500 do begin
      p_Deallocate(Objects[I]);
      Assert(Objects[I]=nil);
    end;
    for I := 0 to 500 do p_Allocate(Objects[I]);
    Assert((Count=1) and (Objects[500]=@Extra));
  finally Free end;
  with ExTypedinCmd.TModule.Create do try
    Initialize;
    p_b(123);
    Assert(p_new_code(4094)=1);
    p_w($ABCD);
    Assert((v_cnt=4097) and (Ord(v_code[0])=123));
    Assert((Ord(v_code[4095])=$CD) and (Ord(v_code[4096])=$AB));
  finally Free end;
  WriteLn('Typed interfaces: trees, callbacks, vectors, point pool and dynamic arrays OK');
end.
