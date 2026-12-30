program UsrXXX;
{$mode objfpc}{$H+}{$B-}{$J-}
uses StdIO;

{ users/math/xxx.m constructs the level-four equations. All factors have
  integral coefficients. Like Poly.m, list heads and terms share a free list
  so the final count measures the high-water mark of the pool. }
const
  Level = 4;
  Sources = 1 shl (Level-1);
  Targets = 1 shl Level;
type
  TNode = record
    Next,Degree,Coeff: Integer
  end;

procedure Run;
var Nodes: array[0..255] of TNode;
    Factors: array[0..3,0..1] of Integer;
    Eq: array[0..Sources-1,0..Targets-1] of Integer;
    Free,Allocated,I,J,N,P: Integer;

  function NewNode: Integer;
  begin
    if Free=0 then begin
      if Allocated=High(Nodes) then Fail('polynomial pool exhausted');
      Inc(Allocated);
      Result:=Allocated
    end else begin
      Result:=Free;
      Free:=Nodes[Result].Next
    end;
    Nodes[Result].Next:=0
  end;

  procedure Release(Head: Integer);
  var Last: Integer;
  begin
    Last:=Head;
    while Nodes[Last].Next<>0 do Last:=Nodes[Last].Next;
    Nodes[Last].Next:=Free;
    Free:=Head
  end;

  procedure Append(var Last: Integer; D,C: Integer);
  var Term: Integer;
  begin
    if C=0 then Exit;
    Term:=NewNode;
    Nodes[Last].Next:=Term;
    Nodes[Term].Degree:=D;
    Nodes[Term].Coeff:=C;
    Last:=Term
  end;

  function Poly(const Coeff: array of Integer): Integer;
  var Last,K: Integer;
  begin
    Result:=NewNode;
    Last:=Result;
    for K:=0 to High(Coeff) do Append(Last,High(Coeff)-K,Coeff[K])
  end;

  { Both operands are temporaries. Merge terms by descending degree. }
  function Add(Left,Right: Integer): Integer;
  var A,B,D,C,Last: Integer;
  begin
    Result:=NewNode;
    Last:=Result;
    A:=Nodes[Left].Next;
    B:=Nodes[Right].Next;
    while (A<>0) or (B<>0) do begin
      D:=Nodes[A].Degree;
      if Nodes[B].Degree>D then D:=Nodes[B].Degree;
      C:=0;
      if Nodes[A].Degree=D then begin
        C:=Nodes[A].Coeff;
        A:=Nodes[A].Next
      end;
      if Nodes[B].Degree=D then begin
        Inc(C,Nodes[B].Coeff);
        B:=Nodes[B].Next
      end;
      Append(Last,D,C)
    end;
    Release(Left);
    Release(Right)
  end;

  { The first operand is temporary. Keep the factor for subsequent products. }
  function Multiply(Left,Factor: Integer): Integer;
  var A,B,Part,Last: Integer;
  begin
    Result:=NewNode;
    B:=Nodes[Factor].Next;
    while (Nodes[Left].Next<>0) and (B<>0) do begin
      Part:=NewNode;
      Last:=Part;
      A:=Nodes[Left].Next;
      while A<>0 do begin
        Append(Last,Nodes[A].Degree+Nodes[B].Degree,Nodes[A].Coeff*Nodes[B].Coeff);
        A:=Nodes[A].Next
      end;
      Result:=Add(Result,Part);
      B:=Nodes[B].Next
    end;
    Release(Left)
  end;

  function Bits(Value: Integer): Integer;
  begin
    Result:=0;
    while Value>0 do begin Inc(Result); Value:=Value shr 1 end
  end;

  function Probability(Source,Target: Integer): Integer;
  var K: Integer;
  begin
    Result:=Poly([1]);
    Source:=Source shl 1;
    for K:=1 to Bits(Source) do begin
      Result:=Multiply(Result,Factors[Source and 3,Target and 1]);
      Source:=Source shr 1;
      Target:=Target shr 1
    end
  end;

  { Strip trailing zeros and select the smaller of a word and its mirror. }
  function Canonical(Value: Integer): Integer;
  var Mirror: Integer;
  begin
    while not Odd(Value) do Value:=Value shr 1;
    Result:=Value;
    Mirror:=0;
    while Value<>0 do begin
      Mirror:=(Mirror shl 1) or (Value and 1);
      Value:=Value shr 1
    end;
    if Mirror<Result then Result:=Mirror
  end;

  procedure LabelOf(Value: Integer);
  var K: Integer;
  begin
    WriteString('P');
    for K:=Bits(Value)-1 downto 0 do
      if Odd(Value shr K) then WriteString('1') else WriteString('0')
  end;

  procedure PrintPoly(Head: Integer);
  var Term,C,D: Integer;
      First: Boolean;
  begin
    Term:=Nodes[Head].Next;
    First:=True;
    if Term=0 then WriteString('0');
    while Term<>0 do begin
      C:=Nodes[Term].Coeff;
      D:=Nodes[Term].Degree;
      if C<0 then begin WriteString('-'); C:=-C end
      else if not First then WriteString('+');
      if (C<>1) or (D=0) then begin
        { Poly's %g occupies six columns for these integral coefficients. }
        WriteString('      ',5-Ord(C>=10));
        WriteNumber(C)
      end;
      if D>0 then WriteString('x');
      if D>1 then begin WriteString('^'); WriteNumber(D) end;
      Term:=Nodes[Term].Next;
      First:=False
    end
  end;

  procedure Equation(Source: Integer);
  var K: Integer;
  begin
    LabelOf(Source);
    WriteString('=');
    for K:=1 to High(Eq[Source]) do
      if Nodes[Eq[Source,K]].Next<>0 then begin
        if K<>1 then WriteString('+');
        WriteString('(');
        PrintPoly(Eq[Source,K]);
        WriteString(')');
        LabelOf(K)
      end;
    WriteString(#10)
  end;

begin
  Free:=0; Allocated:=0;
  Nodes[0].Degree:=-1;
  Factors[0,0]:=Poly([1]);      Factors[0,1]:=Poly([0]);
  Factors[1,0]:=Poly([-1,1]);   Factors[1,1]:=Poly([1,0]);
  Factors[2,0]:=Poly([-1,1]);   Factors[2,1]:=Poly([1,0]);
  Factors[3,0]:=Poly([1,-2,1]); Factors[3,1]:=Poly([-1,2,0]);
  for I:=0 to High(Eq) do
    for J:=0 to High(Eq[I]) do Eq[I,J]:=NewNode;
  for I:=0 to High(Eq) do
    if Odd(I) then
      for J:=1 to (1 shl (Bits(I)+1))-1 do begin
        N:=Canonical(J);
        P:=Probability(I,J);
        Eq[I,N]:=Add(Eq[I,N],P)
      end;
  Equation(1);
  Equation(3);
  WriteNumber(Allocated);
  WriteString(' allocations'#10)
end;

begin
  Run
end.
