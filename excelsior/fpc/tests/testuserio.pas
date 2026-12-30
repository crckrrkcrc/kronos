program TestUserIO;
{$mode objfpc}{$H+}{$C+}{$B-}
uses SysUtils, ExCodeTypes, ExLibInit, ExUserDirect, ExAot38_Lexicon, ExAot41_StdIO,
     ExFormats;
const
  Frame = 100;
  GuestNil = $7FFFFF80;
  Source = 512;
  Buffer = 8192;
  LargeTemplate = 250000;
  Descriptor = 300;
type
  EIOTrap = class(Exception);
var
  LexImage,StreamImage: TCodeModule;
  D: TDirectContext;
  Mem: array[0..270000] of Integer;
  Stack: array[0..15] of Integer;
  Top,SP,Next,MessageId: Integer;
  Opened,Success,Missing,Selected: Boolean;
  InputText,OutputText: RawByteString;

procedure Trap(Code: Integer); cdecl;
begin raise EIOTrap.CreateFmt('IO trap %d',[Code]) end;

function Check(Value: Int64): Integer; cdecl;
begin
  if (Value<=0) or (Value>=D.Limit) then Trap(2);
  Result := Value;
end;

function Reserve(Words: Integer): Integer; cdecl;
begin
  Assert((Words>=0) and (Words<=D.Limit-Top));
  Result := Top;
  Inc(Top,Words);
end;

function Pop: Integer; cdecl;
begin
  Dec(SP);
  Result := Stack[SP];
end;

procedure Push(Value: Integer); cdecl;
begin
  Stack[SP] := Value;
  Inc(SP);
end;

procedure ReturnFrame; cdecl;
begin end;

function BytesAt(Address,Size: Integer): RawByteString;
begin
  SetString(Result,PAnsiChar(@Mem[Address]),Size);
end;

procedure SetText(Address: Integer; const Text: RawByteString);
begin
  if Length(Text)>0 then System.Move(Text[1],Mem[Address],Length(Text));
  PByte(@Mem[Address])[Length(Text)] := 0;
end;

function Service(Op,A,B: Integer): Integer; cdecl;
var Text: RawByteString;
begin
  Result := 0;
  case Op of
    ioReadByte: begin
      if Next>=Length(InputText) then Exit(-1);
      Inc(Next);
      Exit(Ord(InputText[Next]));
    end;
    ioWriteBytes: begin
      Assert((A>0) and (B>0) and (A<D.Limit));
      OutputText += StringReplace(BytesAt(A,B),#30,#10,[rfReplaceAll]);
      Exit(B);
    end;
    ioIsTTY: Exit(Ord(A=0));
    ioOpenCatalog: begin
      Assert(B>=0);
      if Missing then Assert(BytesAt(A,B+1)='bad.msg')
      else Assert(BytesAt(A,B+1)='/etc/SYSERR.ENG');
      Exit(1);
    end;
    ioSelectCatalog: begin
      Assert((A=1) or (A=GuestNil));
      Opened := (A=1) and not Missing;
      Selected := A=1;
      Exit;
    end;
    ioCloseCatalog: begin Assert((A=1) and Selected); Exit end;
    ioCatalogError: Exit(42);
    ioCatalogStatus: begin
      if B=1 then Exit(Ord(Success));
      Exit(Ord(Opened));
    end;
    ioReadCatalog: begin
      Assert((A=0) or (A=1));
      MessageId := B;
      Success := B=42;
      case Cardinal(B) of
        $80000100: Text := StringOfChar('x',600000);
        $80000200: Text := 'y';
        42: Text := 'hello';
      else Text := 'missing' end;
    end;
    ioFormat,ioCheckFormat: begin
      Text := BytesAt(Mem[A],Mem[A+1]+1);
      if Length(Text)>4096 then Trap(2);
      if Mem[A+3]=0 then begin
        if Text='%s' then Check(Mem[Mem[A+2]]);
        Text := FormatBytes(Text,[Mem[Mem[A+2]]]);
      end
      else Text := FormatBytes(Text,[]);
      if Op=ioCheckFormat then Exit;
      if (B<>0) and (Mem[B]<>0) then Text := FormatBytes(Text,[BytesAt(Mem[B],Mem[B+1])]);
      OutputText += Text;
      Exit(Length(Text));
    end;
    ioGetSetting: begin
      if not Missing then Exit(0);
      Text := 'bad.msg';
    end;
    ioPublish: begin
      Assert((A=1) and (Mem[B+1]=Descriptor));
      Mem[Mem[B+1]] := Buffer;
      if Mem[B]=43 then Text := StringOfChar('x',600000) else Text := 'hello';
      Mem[Mem[B+1]+1] := Length(Text);
      SetText(Buffer,Text);
      Exit;
    end;
  else Assert(False) end;
  Result := Reserve(2+Length(Text) div 4);
  Mem[Result] := Length(Text);
  SetText(Result+1,Text);
end;

procedure Call(Slot,Entry: Integer; const Values: array of Integer);
var PC,I: Integer;
begin
  D.Frame := Frame;
  Top := Frame+4;
  SP := 0;
  for I in Values do Push(I);
  if Slot=38 then begin
    D.GlobalBase := 30;
    PC := PLongInt(@LexImage.Data[64+4*LexImage.Pool])[Entry];
    Run38(PC,D);
  end else begin
    D.GlobalBase := 50;
    PC := PLongInt(@StreamImage.Data[64+4*StreamImage.Pool])[Entry];
    Run41(PC,D);
  end;
end;

begin
  D.MX := @Mem[0];
  D.Limit := Length(Mem);
  D.Argument := @Pop;
  D.Trap := @Trap;
  D.Service := @Service;
  D.ReturnFrame := @ReturnFrame;
  D.ResultWord := @Push;
  D.Reserve := @Reserve;
  D.GlobalLimit := 10;
  D.SlowCheck := @Check;
  Success := True;
  Init38(LexImage);
  Init41(StreamImage);
  Call(38,0,[]);
  Assert((Pop=0) and (Mem[35]=1));
  Call(41,0,[]);
  Assert((Pop=0) and (Mem[55]=28));
  Call(41,1,[30]);
  Assert((Mem[54]=1) and (OutputText=#10));
  InputText := 'text'#10;
  Call(41,2,[Source]);
  Assert((Mem[Source]=Ord('t')) and (Mem[54]=1));
  Call(41,5,[Source,3]);
  Assert((Mem[54]=4) and (BytesAt(Source,4)='ext'#0));
  Call(41,8,[Source,3]);
  Assert((Mem[54]=0) and (D.ReadByte(Source,0)=28));
  Call(41,2,[Source]);
  Assert((Mem[52]=0) and (Mem[54]=0) and (Mem[Source]=28));
  Call(41,3,[Source,-1]);
  Assert(Mem[54]=0);
  Call(38,2,[1,42,Descriptor]);
  Assert((Mem[Descriptor]=Buffer) and (Mem[Descriptor+1]=5));
  Call(38,3,[Descriptor]);
  Assert((Mem[Descriptor]=GuestNil) and (Mem[Descriptor+1]=-1));
  SetText(Source,'%%s');
  Call(41,13,[42,Source,2,0,-1]);
  Assert((Mem[54]=5) and (OutputText=#10'hello'));
  Assert((Mem[52]=1) and (MessageId=42));
  SetText(LargeTemplate,'%%s');
  OutputText := '';
  Call(41,13,[LongInt($80000300),LargeTemplate,2,0,-1]);
  Assert((Mem[54]=600003) and (OutputText=StringOfChar('x',600000)+', y'));
  OutputText := #10'hello';
  SetText(Source,'%d');
  Mem[Descriptor] := 12;
  Call(41,12,[Source,1,Descriptor,0]);
  Assert((Mem[54]=2) and (OutputText=#10'hello12'));
  SetText(Source,'%600000d');
  Call(41,12,[Source,7,Descriptor,0]);
  Assert(Mem[54]=600000);
  SetText(Source,'%%d');
  try
    Call(41,13,[42,Source,2,0,-1]);
    Assert(False);
  except
    on E: EConvertError do Assert(SP=0);
  end;
  SetText(Source,'%2000000d');
  Call(41,12,[Source,8,Descriptor,0]);
  Assert(Mem[54]=2000000);
  SetText(Source,'%4097d');
  Call(41,13,[42,Source,5,Descriptor,0]);
  Assert(Mem[54]=4097);
  FillChar(Mem[Source],1048577,Ord('x'));
  try
    Call(41,3,[Source,1048576]);
    Assert(False);
  except
    on E: EIOTrap do Assert(SP=0);
  end;
  SetText(Source,'x');
  Call(38,2,[1,43,Descriptor]);
  Assert((Mem[Descriptor]=Buffer) and (Mem[Descriptor+1]=600000));
  Assert(D.ReadByte(Buffer,599999)=Ord('x'));
  Call(38,7,[GuestNil]);
  Assert((Mem[35]=GuestNil) and not Opened);
  SetText(Source,StringOfChar('a',4097));
  try
    Call(41,13,[42,Source,4096,0,-1]);
    Assert(False);
  except
    on E: EIOTrap do Assert(SP=0);
  end;
  SetText(Source,'%s');
  Mem[Descriptor] := D.Limit+1;
  try
    Call(41,13,[42,Source,1,Descriptor,0]);
    Assert(False);
  except
    on E: EIOTrap do Assert(SP=0);
  end;
  SetText(Source,'x');
  Missing := True;
  Success := False;
  Call(38,0,[]);
  Assert((Pop=0) and (Mem[35]=GuestNil) and Selected);
  Call(41,13,[42,Source,0,0,-1]);
  Assert((Mem[52]=0) and (Mem[53]=42));
  WriteLn('Lexicon and StdIO guest interfaces OK');
end.