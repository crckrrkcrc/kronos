unit ExKronosProcess;
{$mode objfpc}{$H+}{$B-}
interface

uses ExWordArena;

type
  { On-disk/guest layout. No host pointers in the nine-word descriptor. }
  TKronosDescriptor = packed record
    G,L,PC: ADDRESS;
    M: Cardinal;
    S,H,T,XX,prs: LongInt;
  end;

function NewKronosProcess(mem: TWordArena; proc,halt0: Cardinal;
  wsp: ADDRESS; size,owner: Integer; mask: Cardinal; ws: Boolean): ADDRESS;
function ExtractKronos(mem: TWordArena; p: ADDRESS): RawByteString;

implementation
uses SysUtils;

function NewKronosProcess(mem: TWordArena; proc,halt0: Cardinal;
  wsp: ADDRESS; size,owner: Integer; mask: Cardinal; ws: Boolean): ADDRESS;
var hw: TKronosDescriptor; g,pc,i: LongInt;
    raw: array[0..8] of LongInt absolute hw;
  procedure decode(code: Cardinal; var global,entry: LongInt);
  var table: ADDRESS;
  begin
    global := mem.ReadWord(code and $FFFFFF);
    table := mem.ReadWord(global);
    entry := mem.ReadWord(table+LongInt(code shr 24));
  end;
begin
  Result := 0;
  if (wsp<=0) or (size<=30) then Exit;
  mem.ReadWord(wsp+size-1);
  hw := Default(TKronosDescriptor);
  decode(proc,hw.G,hw.PC);
  decode(halt0,g,pc);
  hw.L := wsp+9; hw.M := mask; hw.S := hw.L+5;
  hw.H := wsp+size-1; hw.prs := owner;
  for i:=0 to High(raw) do mem.WriteWord(wsp+i,raw[i]);
  mem.WriteWord(hw.L,g);
  mem.WriteWord(hw.L+1,0);
  pc := pc or Low(LongInt);
  if not ws then begin
    pc := pc or $40000000;
    mem.WriteWord(hw.L+3,Low(LongInt));
  end;
  mem.WriteWord(hw.L+2,pc);
  mem.WriteWord(hw.L+4,0);
  Result := wsp;
end;

function ExtractKronos(mem: TWordArena; p: ADDRESS): RawByteString;
var g,l,pc,tab,link,no,depth,i: LongInt;
    frames: array[0..255] of ADDRESS;

  function find_proc(table,offset: LongInt): Integer;
  var j,npc,cpc,first: LongInt;
  begin
    Result := 0; npc := 0; first := High(LongInt);
    for j:=0 to 255 do begin
      if not mem.ValidBytes(table,j*4,4) then Exit(-1);
      cpc := mem.ReadWord(table+j);
      if cpc<first then first := cpc;
      if first<(j+1)*4 then Exit(-1);
      if (offset>=cpc) and (cpc>=npc) then begin npc := cpc; Result := j end;
      if (j+1)*4=first then Exit;
    end;
    Result := -1;
  end;

  function readModule(global: ADDRESS; var text: RawByteString; initial: Boolean): Boolean;
  var name: ADDRESS; j: Integer; ch: Byte; labelText: RawByteString;
  begin
    Result := False;
    if not mem.ValidBytes(global,0,8) then Exit;
    tab := mem.ReadWord(global);
    name := mem.ReadWord(global+1);
    if not mem.ValidBytes(tab,0,4) then Exit;
    labelText := '';
    for j:=0 to 31 do begin
      if not mem.ValidBytes(name,j,1) then Exit;
      ch := (Cardinal(mem.ReadWord(name+j div 4)) shr (8*(j mod 4))) and 255;
      if ch=0 then Break;
      labelText += AnsiChar(ch);
    end;
    if initial then text += LineEnding+'#' else text += ' { '+LineEnding;
    text += labelText+':';
    Result := True;
  end;

begin
  Result := '#ILLEGAL process: '+IntToHex(p,8);
  if not mem.ValidBytes(p,0,SizeOf(TKronosDescriptor)) then Exit;
  g := mem.ReadWord(p); l := mem.ReadWord(p+1); pc := mem.ReadWord(p+2);
  Result := '#process: '+IntToHex(p,8)+' cause: ['+IntToHex(mem.ReadWord(p+6),2)+']';
  if l=0 then Exit;
  if not readModule(g,Result,True) then Exit(Result+' illegal global links');
  FillChar(frames,SizeOf(frames),0);
  for depth:=0 to High(frames) do begin
    if not mem.ValidBytes(l,0,16) then
      Exit(Result+LineEnding+'illegal register L='+IntToHex(l,8));
    for i:=0 to depth-1 do
      if frames[i]=l then Exit(Result+LineEnding+'cyclic frame L='+IntToHex(l,8));
    frames[depth] := l;
    no := find_proc(tab,pc);
    if no<0 then Exit(Result+' invalid P-tab!');
    Result += Format(' %x [%x]',[no,Int64(pc)-mem.ReadWord(tab+no)]);
    if mem.ReadWord(l+1)=0 then Exit;
    link := mem.ReadWord(l+2);
    if link<0 then
      if not readModule(mem.ReadWord(l),Result,False) then Exit(Result+' illegal global links');
    pc := link and $FFFF;
    l := mem.ReadWord(l+1);
  end;
  Result += ' frame limit';
end;
end.
