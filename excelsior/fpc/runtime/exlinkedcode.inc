{ sys/util/major/link.m writes a fixed startup routine and four tables
  in the string pool. Recover the module boundaries before graph linking
  so hosted services work for internal imports just as for separate files. }
procedure DecodeLinked(var Root: TCodeModule; out Members: TCodeModules);
const
  Startup: array[0..44] of Cardinal = (
    $000000AE,$00000008,$341308C9,$00153513,$B56134B5,
    $89101035,$642536B5,$6039B588,$E409143A,$1AA2002A,
    $60292613,$2638B588,$70886028,$14E40914,$181FE50A,
    $88652526,$3A6039B5,$2AE40914,$181AA200,$88602926,
    $60282438,$37890289,$70602728,$14E40914,$1D1FE50A,
    $88662526,$3A6039B5,$2AE40914,$151AA200,$88602926,
    $E4091438,$C8602928,$E4091470,$1FE50A14,$6725261A,
    $6039B588,$E409143A,$1AA2002A,$60292614,$E83BB588,
    $A413C8CE,$E40914B1,$1FE50A14,$00D1CA19,$FFFFFFCA);
  First = 24;
  LocalRef = 1;
  ExternalRef = 2;
type
  TLayout = record
    Start,Limit,Imports,G,Code: Integer;
    Image: TCodeModule;
    Visited: Boolean;
  end;
var
  Layout: array of TLayout;
  Refs: TBytes;
  Stop,R,E,B,T,I,J,N,P,Init,Remaining: Integer;

  procedure Invalid(const Why: string);
  begin
    raise ECodeFormat.Create(Root.Path+': invalid link '+Why);
  end;

  function Number(Index: Integer): Integer;
  var V: Cardinal;
  begin
    if (Index<0) or (Index>=Stop) then Invalid('offset');
    V := WordAt(Root.Data,Index);
    if V>MaxGraphBytes div 4 then Invalid('word');
    Result := V;
  end;

  procedure Mark(Table,Kind: Integer);
  var K,A: Integer;
  begin
    for K:=1 to Number(Table) do begin
      A := Number(Table+K);
      if (A<First) or (A>=R) or (Refs[A]<>0) then Invalid('relocation');
      Refs[A] := Kind;
      Inc(Remaining);
    end;
  end;

  procedure Consume(A,Kind: Integer);
  begin
    if (A<First) or (A>=R) or (Refs[A]<>Kind) then Invalid('reference');
    Refs[A] := 0;
    Dec(Remaining);
  end;

  function Locate(A: Integer): Integer;
  begin
    for Result:=0 to High(Layout) do
      if Layout[Result].Start=A then Exit;
    Invalid('module reference');
    Result := -1;
  end;

  procedure ExtractImage(var L: TLayout);
  var A,K,Q,PoolSize,CodeSize,ProcBytes,MultiCount: Integer;
      Data: TBytes;

    procedure Put(Index,Value: Integer);
    begin
      PCardinal(@Data[Index*4])^ := NtoLE(Cardinal(Value));
    end;

  begin
    with L do begin
      G := Number(Start);
      if (G<Start+3) or (G+2>=Limit) then Invalid('globals');
      Code := Number(G);
      if (Number(G-1)<>Start) or (Number(G+1)<>Start+1) or
         (Code<G+2) or (Code>=Limit) then Invalid('module layout');
      Consume(Start,LocalRef);
      Consume(G-1,LocalRef);
      Consume(G,LocalRef);
      Consume(G+1,LocalRef);
      Imports := G-1;
      while (Imports>Start+1) and (Refs[Imports-1]<>0) do Dec(Imports);
      PoolSize := Imports-Start-1;
      CodeSize := Limit-Code;
      if (PoolSize<1) or (G-Imports>256) then Invalid('import layout');

      { MX stores byte offsets in the procedure table. The first body
        starts immediately after the table, in any procedure order. }
      ProcBytes := CodeSize*4;
      K := 0;
      while K*4<ProcBytes do begin
        if WordAt(Root.Data,Code+K)>=Cardinal(CodeSize*4) then Invalid('procedure');
        Q := WordAt(Root.Data,Code+K);
        if Q<ProcBytes then ProcBytes := Q;
        Inc(K);
      end;
      if K*4<>ProcBytes then Invalid('procedure table');
      MultiCount := 0;
      for A:=1 to Number(B) do begin
        Q := Number(B+2*A-1);
        if (Q>=G+2) and (Q<Code) then Inc(MultiCount);
      end;
      SetLength(Data,(K_info_size+PoolSize+CodeSize+MultiCount*2)*4);
      Put(0,K_cur_vers);
      Put(3,PoolSize);
      Put(4,CodeSize);
      Put(7,Code-G+1);
      Put(8,1);
      Put(9,K);
      Put(10,MultiCount);
      Move(Root.Data[(Start+1)*4],Data[K_info_size*4],PoolSize*4);
      Move(Root.Data[Code*4],Data[(K_info_size+PoolSize)*4],CodeSize*4);
      K := K_info_size+PoolSize+CodeSize;
      for A:=1 to Number(B) do begin
        Q := Number(B+2*A-1);
        if (Q<G+2) or (Q>=Code) then Continue;
        Put(K,Q-G);
        Put(K+1,Number(B+2*A));
        Inc(K,2);
        Dec(Remaining);
      end;
      Image.Path := Root.Path;
      Image.Data := Data;
      Decode(Image,False,True);
      { link removes named imports. Resolve its local DFT separately. }
      SetLength(Image.Imports,G-Imports-1);
      Inc(Image.Globals,Length(Image.Imports));
    end;
  end;

  procedure Visit(Index: Integer);
  var A,K,Target,Value: Integer;
  begin
    if Layout[Index].Visited then Exit;
    Layout[Index].Visited := True;
    with Layout[Index] do
      for K:=High(Image.Imports) downto 0 do begin
        A := Imports+K;
        Value := Number(A);
        if Refs[A]=ExternalRef then begin
          Consume(A,ExternalRef);
          if Value>=Length(Root.Imports) then Invalid('external import');
          Image.Imports[K] := Root.Imports[High(Root.Imports)-Value];
        end else begin
          Consume(A,LocalRef);
          Target := Locate(Value);
          Image.Imports[K].Name := Layout[Target].Image.Name;
          Image.Imports[K].Stamp := High(Cardinal);
          Visit(Target);
        end;
      end;
    Inc(Init);
    if Number(T+Init)<>Layout[Index].Start then Invalid('initialization order');
  end;

begin
  Members := nil;
  if (Root.Code<>Length(Startup)) or (Root.Procs<>2) or (Root.Pool<8) then Exit;
  Stop := K_info_size+Root.Pool;
  for I:=0 to High(Startup) do
    if WordAt(Root.Data,Stop+I)<>Startup[I] then Exit;
  R := Number(20); E := Number(21); B := Number(22); T := Number(23);
  if (R<First) or (E<=R) or (B<=E) or (T<=B) or (T>=Stop) or
     (R+1+Number(R)<>E) or (E+1+Number(E)<>B) or
     (B+1+2*Number(B)<>T) or (Number(B)>1000) or
     (Number(R)>1000) or (Number(E)>1000) then Invalid('tables');
  N := Number(T);
  if (N<1) or (N>100) or (T+1+N<>Stop) then Invalid('module count');
  SetLength(Layout,N);
  for I:=0 to N-1 do begin
    P := Number(T+1+I);
    if (P<First) or (P>=R) then Invalid('module offset');
    J := I;
    while (J>0) and (Layout[J-1].Start>P) do begin
      Layout[J].Start := Layout[J-1].Start;
      Dec(J);
    end;
    Layout[J].Start := P;
  end;
  if Layout[0].Start<>First then Invalid('root offset');
  SetLength(Refs,R);
  Remaining := Number(B);
  Mark(R,LocalRef);
  Mark(E,ExternalRef);
  for I:=0 to N-1 do begin
    if I+1<N then Layout[I].Limit := Layout[I+1].Start else Layout[I].Limit := R;
    ExtractImage(Layout[I]);
    for J:=0 to I-1 do
      if Layout[J].Image.Name=Layout[I].Image.Name then Invalid('duplicate name');
  end;
  { Decode already verified the outer filename. Keep the inner program
    name for cyclic imports and runtime services such as echo. }
  Init := 0;
  Visit(0);
  if (Init<>N) or (Remaining<>0) then Invalid('unused table entries');
  Root := Layout[0].Image;
  SetLength(Members,N-1);
  for I:=1 to N-1 do Members[I-1] := Layout[I].Image;
end;
