program TestTypedUnits;
{$mode objfpc}{$H+}{$C+}
uses SysUtils, ExKronos, ExTypedBase, ExTypedSpeed, ExTypedGenlib,
  ExTypedVePbl, ExTypedBrd, ExTypedConfignet, ExTypedAbcDefs;

type
  TSpeed = class(ExTypedSpeed.TModule)
    Calls, Allocated, Released: Integer;
    Live: array[1..2048] of Boolean;
    function Host_Random_RanGe(A,B: LongInt): LongInt; override;
    procedure Host_cdsHeap_Allocate(var P: TExAddress; N: LongInt); override;
    procedure Host_cdsHeap_Deallocate(var P: TExAddress; N: LongInt); override;
    function Host_Args_Num_query(var N: LongInt): Boolean; override;
  end;
  TLibrary = class(ExTypedGenlib.TModule)
    Board: TBoard;
    Parts: array[0..6] of TPackage;
    Count, Printed: Integer;
    Saved: Boolean;
    procedure Host_StdIO_print(const F: RawByteString; const A: array of const); override;
    procedure Host_pedModel_cre_ctype(var P: PPackage; N: LongInt; B: PBoard); override;
    procedure Host_pedModel_cre_board(var B: PBoard); override;
    procedure Host_pedModel_WriteModel(const S: RawByteString; B: PBoard); override;
  end;
  TBrd = class(ExTypedBrd.TModule)
    Mode: AnsiChar;
    Item: TModel;
    Written, Failed: Boolean;
    procedure Host_Args_ScanFlags; override;
    procedure Host_Args_TakeWord(var A: array of AnsiChar); override;
    procedure Host_Terminal_print(const F: RawByteString; const A: array of const); override;
    function Host_Args_Flag_query(C: AnsiChar): Boolean; override;
    function Host_Model_NewObject(K: TModelKind): PModel; override;
    function Host_ModelIO_ReadModel(const S: RawByteString): PModel; override;
    procedure Host_BRDout_WriteBRD(P: PModel); override;
  end;
  TNetwork = class(ExTypedConfignet.TModule)
    function Host_ip_definedriver(const S: RawByteString; const R: array of TIpRange;
                                  G: Boolean): LongInt; override;
  end;
  TDictionary = class(ExTypedAbcDefs.TModule)
    procedure Host_Streams_Why_query(N: LongInt; var S: array of AnsiChar); override;
  end;

function TSpeed.Host_Random_RanGe(A,B: LongInt): LongInt;
begin
  Assert((A=0) and (B=2047));
  Inc(Calls);
  Result := Calls*17 mod (B+1);
end;

procedure TSpeed.Host_cdsHeap_Allocate(var P: TExAddress; N: LongInt);
begin
  Assert(N=9);
  P := Allocated mod 2048+1;
  Assert(not Live[P]);
  Live[P] := True;
  Inc(Allocated);
end;

procedure TSpeed.Host_cdsHeap_Deallocate(var P: TExAddress; N: LongInt);
begin
  Assert((N=9) and Live[P]);
  Live[P] := False;
  Inc(Released);
end;

function TSpeed.Host_Args_Num_query(var N: LongInt): Boolean;
begin N := 2; Result := False end;

procedure TLibrary.Host_StdIO_print(const F: RawByteString; const A: array of const);
begin Assert(Length(A)=1); Inc(Printed) end;

procedure TLibrary.Host_pedModel_cre_ctype(var P: PPackage; N: LongInt; B: PBoard);
begin
  Assert((B=@Board) and (N>=8) and (N<=40));
  P := @Parts[Count];
  Inc(Count);
end;

procedure TLibrary.Host_pedModel_cre_board(var B: PBoard);
begin B := @Board end;

procedure TLibrary.Host_pedModel_WriteModel(const S: RawByteString; B: PBoard);
begin Saved := (S='LIB') and (B=@Board) and (BufferText(B^.Name)='lib') end;

procedure TBrd.Host_Args_ScanFlags;
begin Written := False end;

procedure TBrd.Host_Args_TakeWord(var A: array of AnsiChar);
begin PutText(A,'test') end;

procedure TBrd.Host_Terminal_print(const F: RawByteString; const A: array of const);
begin
  Assert((Length(A)=1) and (A[0].VType=vtAnsiString));
  Failed := AnsiString(A[0].VAnsiString)='missing';
end;

function TBrd.Host_Args_Flag_query(C: AnsiChar): Boolean;
begin Result := C=Mode end;

function TBrd.Host_Model_NewObject(K: TModelKind): PModel;
begin Assert(K=chiptype); Result := @Item end;

function TBrd.Host_ModelIO_ReadModel(const S: RawByteString): PModel;
begin
  Assert(S='test');
  if BufferText(Item.Name)='' then raise EModelFault.Create('missing');
  Result := @Item;
end;

procedure TBrd.Host_BRDout_WriteBRD(P: PModel);
begin Written := P=@Item end;

function TNetwork.Host_ip_definedriver(const S: RawByteString; const R: array of TIpRange;
                                        G: Boolean): LongInt;
begin
  Assert((S='arc0') and (Length(R)=1) and not G);
  Assert((R[0].&from=1) and (R[0].&to=2));
  Result := 37;
end;

procedure TDictionary.Host_Streams_Why_query(N: LongInt; var S: array of AnsiChar);
begin Assert(N=-3); PutText(S,'other') end;

var
  A,B: ExTypedVePbl.TModule;
  Text: array[0..79] of AnsiChar;
begin
  A := ExTypedVePbl.TModule.Create;
  B := ExTypedVePbl.TModule.Create;
  A.Initialize;
  A.v_Scale := 17;
  B.Initialize;
  Assert((A.v_Scale=17) and (B.v_Scale=8));
  A.Free;
  B.Free;
  with TNetwork.Create do try Assert(Run=37) finally Free end;
  with TSpeed.Create do try
    Assert(Run=0);
    Assert((Calls=4098) and (Allocated=4096) and (Released=4096));
  finally Free end;
  with TLibrary.Create do try
    Assert(Run=0);
    Assert(Saved and (Count=7) and (Printed=7));
    Assert(BufferText(Parts[6].Name)='DIP40');
    Assert((Parts[6].pins[20].x=19*96) and (Parts[6].pins[20].y=576));
    Assert((Parts[6].pins[39].x=0) and (Parts[6].pins[39].tool=4));
  finally Free end;
  with TBrd.Create do try
    Mode := 'w';
    Assert((Run=0) and Failed and not Written);
    Mode := 'r';
    Assert((Run=0) and (BufferText(Item.Name)='test'));
    Mode := 'w';
    Assert((Run=0) and Written);
  finally Free end;
  with TDictionary.Create do try
    ClearText(Text);
    p_VisError(c_NoSuchWord,Text);
    Assert((Length(BufferText(Text))=17) and (Ord(Text[0])=$EE));
    p_VisError(-3,Text);
    Assert(BufferText(Text)='other');
  finally Free end;
  WriteLn('Typed programs: initialization, host calls, buffers, loops, errors and DIP pins OK');
end.
