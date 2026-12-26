program ExGraph;
{$mode objfpc}{$H+}
uses cthreads, Classes, SysUtils, Math, ExKernel, ExLoader, ExFileSystem, ExFiles,
  ExCode, ExLegacyVideo, ExUsers, ExDefErrors, ExFonts, ExValues, ExSDLGraph, ExOptionalApps;

type
  TPanel = class
    Kernel: TExKernel;
    Host: TSDLGraph;
    Pending,Smoke,GotKey,GotClick,Paint,Classic,Labtam,Vector,FirstMouse,NewModel: Boolean;
    CDS,CadDisk,ImportMDL,Copper,Project,Route,Erase,OtherLayer: Boolean;
    FontDisk,BitmapFont,StrokeFont,TED: Boolean;
    Robot,Piano,Perc,Chess,Played: Boolean;
    Viewer,CadMenu,Compass,WindowDemo,MenuDemo,Orbit: Boolean;
    ArchiveDisk,Cave,Udav,Runner,Blocks,Layout,StartLeft: Boolean;
    Period: Integer;
    PCBName: string;
    W,H,Wait,Frames,Ink: Integer;
    NextFrame,DropStart: QWord;
    FallPolls: Integer;
    WaitingForKey,RobotRunning: Boolean;
    RobotKeys: string;
    PlayerMove,Reply,FirstInk: Integer;
    Pixels,Initial: array of Cardinal;
    Changed,PeakChange: Integer;
    procedure PlayTone(Value: Integer);
    procedure DispatchGUI;
    function ReadLabKey(Video: TLegacyVideo): Integer;
    function Poll(const Memory: array of LongInt; Bitmap,Palette,CursorBase,Timeout: Integer;
                  out DX,DY,Keys,Key: Integer): Boolean;
  end;

var Panel: TPanel;

procedure TPanel.PlayTone(Value: Integer);
begin
  Period:=Value
end;

procedure TPanel.DispatchGUI;
var Ch: Char; Row: Integer; Name: string;
begin
  Pending:=False;
  if Host=nil then begin
    Name:=ParamStr(2);
    if Blocks then Name:=Name+' | y start, 7/9 move, 8 rotate, Space drop, p pause';
    if Piano then Name:=Name+' | A W S E D F T G Y H U J | +/- octave';
    if Robot then Name:=Name+' | arrows, 5 rotate, Space run, +/- level';
    if Viewer then Name:=Name+' | arrows then Space, 0 reset, Esc exit';
    if Chess then Name:=Name+' | arrows, 5 select';
    Host:=TSDLGraph.CreatePanel('Excelsior | '+Name+' | F12',W,H)
  end;
  if Period>0 then begin
    Host.Tone(Period);
    Played:=Period=2272;
    Period:=0
  end;
  if Paint then begin
    Host.Draw(Pixels);
    Inc(Frames);
    if Smoke and CDS and (Frames=25) then begin
      { EDITOR / write board. Release selects the popup item. }
      Host.PushClick(128,108,True);
      if Copper then Host.PushClick(48,110,False) else Host.PushClick(48,86,False)
    end;
    if Smoke and CDS and (Frames=60) then Host.PushKey($40000045);
    { Show / chip by cursor with no previous selection, even on a blank sheet. }
    if Smoke and Classic and (Frames=28) then begin
      Host.PushClick(94,H-1-70,True);
      Host.PushClick(94,H-1-131,False);
      Host.PushClick(320,H-1-160,True);
      Host.PushClick(320,H-1-160,False)
    end;
    { General / write model with a new name. }
    if Smoke and Classic and (Frames=45) then begin
      Host.PushClick(188,H-1-70,True);
      Host.PushClick(188,H-1-81,False);
      Host.PushKey(Ord('2')); Host.PushKey(13)
    end;
    { Connect D1.1 to D2.1 around the intervening pads. Then try to
      short the new track to net b. Erase uses a fresh editor session. }
    if OtherLayer then case Frames of
      10: Host.PushKey(Ord('l'));
      15: Host.PushMotion(155,63);
      20: Host.PushKey(Ord('d'));
      30: Host.PushKey(Ord('t'));
      40: Host.PushMotion(165,61);
      50: Host.PushKey(Ord('t'));
      60: Host.PushKey(Ord('w'))
    end;
    if Route or Erase then case Frames of
       6: Host.PushMotion(138,66);
      10: Host.PushKey(Ord('a'));
      15: if Route then Host.PushMotion(138,63) else Host.PushMotion(138,65);
      20: if Route then Host.PushKey(Ord('t')) else Host.PushKey(Ord('d'));
      25: if Route then Host.PushMotion(174,63) else Host.PushMotion(155,63);
      30: if Route then Host.PushKey(Ord('t')) else Host.PushKey(Ord('d'));
      35: if Route then Host.PushMotion(174,66) else Host.PushMotion(174,65);
      40: if Route then Host.PushKey(Ord('t')) else Host.PushKey(Ord('d'));
      44: if Route then Host.PushKey(Ord('n'));
      48: if Route then Host.PushKey(Ord('t'));
      52: if Route then Host.PushMotion(174,75);
      56: if Route then Host.PushKey(Ord('t'));
      62: Host.PushKey(Ord('w'))
    end;
    if Smoke and TED and (Frames=2) then Host.PushKey(27);
    if Smoke and FontDisk then begin
      if StrokeFont then case Frames of
        6: Host.PushKey($4000004F);
        12: Host.PushKey(32);
        18: Host.PushKey(Ord('w'))
      end else if BitmapFont then case Frames of
        5: begin Host.PushClick(27,75,True); Host.PushClick(27,75,False) end;
        16: begin Host.PushClick(215,125,True); Host.PushClick(215,125,False) end;
        28: begin Host.PushClick(6,9,True); Host.PushClick(6,9,False) end
      end else case Frames of
        6: Host.PushMotion(218,165);
        12: Host.PushClick(218,165,True);
        16: Host.PushClick(218,165,False);
        26: Host.PushKey(Ord('w'))
      end;
      if Frames=45 then Host.PushKey($40000045)
    end;
    if Smoke and Project and (Frames=70) then Host.PushKey($40000045);
    if Smoke and Classic and (Frames=79) then Host.PushKey($40000045);
    if Smoke and ArchiveDisk then begin
      if Cave or Udav then case Frames of
        1,2: if StartLeft then Host.PushKey($40000050) else Host.PushKey($4000004F);
        4: if Udav then Host.PushKey(32);
        6: Host.PushKey($40000045)
      end;
      if Blocks then begin
        if Frames=1 then Host.PushKey(Ord('y'));
        { Ignore blocking reads at the ready prompt. The game polls
          without waiting once before each row of the falling piece. }
        if Wait=0 then begin
          Inc(FallPolls);
          case FallPolls of
            1: DropStart:=GetTickCount64;
            3: begin
              WriteLn('Two fall steps ms=',GetTickCount64-DropStart);
              Host.PushKey(Ord('7'))
            end;
            5: Host.PushKey(32);
            8: Host.PushKey($40000045)
          end
        end
      end;
      if Runner then case Frames of
        2: Host.PushKey($4000004F);
        7: Host.PushKey(Ord('+'));
        12: Host.PushKey($40000045)
      end;
      if Layout then case Frames of
        1: Host.PushKey(Ord('n'));
        3: Host.PushKey(Ord('b'));
        5: Host.PushKey(Ord('c'));
        7: Host.PushKey(Ord('d'));
        9: Host.PushKey(Ord('v'));
        11: Host.PushKey(Ord('t'));
        13: Host.PushKey(Ord('a'));
        15: Host.PushKey(Ord('1'));
        17: Host.PushKey(13);
        19: Host.PushKey(Ord('w'));
        21: Host.PushKey(Ord('r'));
        23: Host.PushKey(Ord('s'));
        26: Host.PushKey($40000045)
      end
    end else if Smoke and Robot then begin
      if Frames<=Length(RobotKeys) then case RobotKeys[Frames] of
        'R': Host.PushKey($4000004F);
        'L': Host.PushKey($40000050);
        'U': Host.PushKey($40000052);
        'D': Host.PushKey($40000051);
        else Host.PushKey(Ord(RobotKeys[Frames]))
      end else if not WaitingForKey then RobotRunning:=True
      else if RobotRunning then Host.PushKey($40000045)
    end else if Smoke and Piano then begin
      if Frames=1 then Host.PushKey(Ord('h'));
      if Frames=6 then Host.PushKey(27)
    end else if Smoke and Perc then begin
      if Frames=7 then Host.PushKey(27)
    end else if Smoke and WindowDemo then begin
      case Frames of
        1,4: Host.PushKey(Ord('n'));
        8: Host.PushKey(Ord('c'));
        10: Host.PushKey(Ord('+'));
        12: Host.PushKey(Ord('-'));
        14: Host.PushKey(Ord('m'));
        16: Host.PushKey(Ord('x'));
        18: Host.PushKey(27)
      end
    end else if Smoke and MenuDemo then begin
      if Frames=2 then Host.PushKey(Ord('s'));
      if Frames=6 then Host.PushKey(13);
      if Frames=16 then Host.PushKey($40000045)
    end else if Smoke and Viewer then begin
      case Frames of
        1: Host.PushKey($4000004F);
        2: Host.PushKey(32);
        3: Host.PushKey(Ord('n'));
        6: Host.PushKey(27)
      end
    end else if Smoke and CadMenu then begin
      if Frames=1 then Host.PushKey(Ord('p'));
      if Frames=18 then Host.PushKey($40000045)
    end else if Smoke and Compass then begin
      case Frames of
        1: Host.PushKey($4000004F);
        2: Host.PushKey($40000052);
        3: Host.PushKey(13);
        8: Host.PushKey($40000045)
      end
    end else if Smoke and Chess then begin
      case Frames of
        1..3: Host.PushKey($40000051);
        4,7: Host.PushKey(Ord('5'));
        5,6: Host.PushKey($40000052);
        10: Host.PushKey($40000045)
      end
    end else if Smoke and (Frames=1) then begin
      if TED then Host.PushKey(32)
      else if FontDisk then begin
        if StrokeFont then Host.PushKey(13)
      end else if CDS then begin
        if NewModel then begin Row:=172; Name:='demo' end
        else if ImportMDL then begin Row:=108; Name:='mbus' end
        else begin Row:=188; Name:=PCBName end;
        Host.PushClick(148,Row,True);
        Host.PushClick(148,Row,False);
        for Ch in Name do Host.PushKey(Ord(Ch));
        Host.PushKey(13)
      end else if Vector then begin
        Host.PushKey($40000049);
        Host.PushKey($4000004F);
        Host.PushKey(27);
        Host.PushKey(Ord('s'))
      end else if Labtam then begin
        Host.PushKey($4000004F);
        Host.PushKey(Ord('z'));
        Host.PushKey(Ord('e'))
      end else if Classic then begin
        if NewModel then begin Row:=136; Name:='demo' end
        else begin Row:=126; Name:='mbus' end;
        Host.PushClick(156,H-1-Row,True);
        Host.PushClick(156,H-1-Row,False);
        for Ch in Name do Host.PushKey(Ord(Ch));
        Host.PushKey(13)
      end else begin
        Host.PushClick(W div 2,H div 2,True);
        Host.PushClick(W div 2,H div 2,False);
        Host.PushKey($40000052)
      end;
      if not (Classic or Labtam or CDS or Project or FontDisk or TED) then Host.PushKey($40000045)
    end
  end;
  Host.Pump(Wait);
  if Smoke and (Frames>80) and (not Robot or (Frames>800)) then raise Exception.Create('SDL event timeout')
end;

function TPanel.ReadLabKey(Video: TLegacyVideo): Integer;
const Colors: array[0..3] of Cardinal=($FF101820,$FFE7C480,$FF619B9D,$FFFFFFFF);
var X,Y,I,J,R: Integer; F: TFontCell; Font: ICell; Ch: AnsiChar;
begin
  W:=800; H:=300; Ink:=0;
  SetLength(Pixels,W*H);
  for Y:=0 to 251 do for X:=0 to W-1 do begin
    I:=Video.Pixel(X,Y);
    Pixels[(H-1-Y)*W+X]:=Colors[I];
    if I<>0 then Inc(Ink)
  end;
  FillDWord(Pixels[0],48*W,Colors[0]);
  Font:=DefaultFont; F:=FontOf(Font);
  for R:=0 to 3 do begin
    X:=0;
    for Ch in Video.Rows[R] do begin
      if X+F.W>W then Break;
      for J:=0 to Min(11,F.H-1) do for I:=0 to F.W-1 do
        if F.Ink(Ord(Ch),I,J) then Pixels[(R*12+Min(11,F.H-1)-J)*W+X+I]:=Colors[3];
      Inc(X,F.Advance(Ord(Ch)))
    end
  end;
  Paint:=True; Wait:=30;
  repeat
    Pending:=True; Kernel.Delay(1); Paint:=False;
    if Host.Quit then Exit(-1);
    Result:=Host.Key; Host.Key:=0
  until Result<>0;
  if Vector then case Result of
    27: Result:=10;
    Ord('='): Result:=Ord('+')
  end;
  GotKey:=True
end;

function TPanel.Poll(const Memory: array of LongInt; Bitmap,Palette,CursorBase,Timeout: Integer;
                     out DX,DY,Keys,Key: Integer): Boolean;
const
  Levels: array[0..15] of Cardinal=(15,7,11,3,13,5,9,1,14,6,10,2,12,4,8,0);
  Lab: array[0..3] of Cardinal=($FF101820,$FFE7C480,$FF619B9D,$FFFFFFFF);
var I,J,K,X,Y,N,Stride,Offset,P,C: Integer;
    Base: array[0..3] of Integer;
    Planes: array[0..3] of Cardinal;
    Colors: array[0..15] of Cardinal;
  procedure Bounds(A,Count: Integer);
  begin
    if (A<=0) or (A>Length(Memory)-Count) then raise Exception.Create('Invalid display address')
  end;
begin
  Paint:=Smoke or (GetTickCount64>=NextFrame);
  if Paint then begin
    NextFrame:=GetTickCount64+16;
    Bounds(Bitmap,8);
    Stride:=Memory[Bitmap+2];
    case Memory[Bitmap] of
      800: begin W:=800; H:=300; N:=2; Offset:=0 end;
      512: begin W:=480; H:=360; N:=4; Offset:=(512-H)*16 end;
      480: begin W:=480; H:=360; N:=4; Offset:=0 end;
      else raise Exception.Create('Unknown display')
    end;
    { 480 visible columns in a 512-bit row. Labtam has no padding. }
    if ((W=480) and (Stride<>16)) or ((W=800) and (Stride<>25)) then
      raise Exception.Create('Invalid display stride');
    Bounds(Bitmap,6+N);
    for I:=0 to N-1 do begin
      P:=Memory[Bitmap+6+I];
      Bounds(P,Offset+Stride*H);
      Base[I]:=P+Offset
    end;
    if N=2 then for I:=0 to 3 do Colors[I]:=Lab[I]
    else begin
      if Offset=0 then Bounds(Palette,16) else Bounds(Palette,48);
      for I:=0 to 15 do begin
        Colors[I]:=$FF000000;
        for J:=0 to 2 do begin
          if Offset=0 then C:=Levels[(Memory[Palette+I] shr (4*J)) and 15]*17
          else C:=EnsureRange(Memory[Palette+3*I+J],0,3)*85;
          Colors[I]:=Colors[I] or (Cardinal(C) shl (16-8*J))
        end
      end
    end;
    SetLength(Pixels,W*H);
    Ink:=0;
    for Y:=0 to H-1 do for X:=0 to W div 32-1 do begin
      for I:=0 to N-1 do Planes[I]:=Cardinal(Memory[Base[I]+Y*Stride+X]);
      for J:=0 to 31 do begin
        K:=0;
        for I:=0 to N-1 do if Odd(Planes[I] shr J) then K:=K or (1 shl I);
        Pixels[Y*W+32*X+J]:=Colors[K];
        if Colors[K]<>Pixels[0] then Inc(Ink)
      end
    end
  end;
  if Smoke and (Frames=0) then FirstInk:=Ink;
  if Smoke and (Viewer or CadMenu or Compass or ArchiveDisk or WindowDemo or MenuDemo) then begin
    if Frames=0 then Initial:=Copy(Pixels)
    else begin
      Changed:=0;
      for I:=0 to High(Pixels) do if Pixels[I]<>Initial[I] then Inc(Changed);
      PeakChange:=Max(PeakChange,Changed)
    end
  end;
  if Smoke and Chess and Paint then begin
    { chessBoard.fixmove writes the player's first move on the right,
      then the computer's reply on the next line in the left column. }
    PlayerMove:=0; Reply:=0;
    for Y:=23 to 33 do for X:=640 to 739 do
      if Pixels[Y*W+X]<>Pixels[0] then Inc(PlayerMove);
    for Y:=35 to 45 do for X:=540 to 639 do
      if Pixels[Y*W+X]<>Pixels[0] then Inc(Reply);
    if (Frames=0) and (PlayerMove+Reply<>0) then raise Exception.Create('Unexpected move log');
  end;
  WaitingForKey:=Timeout=-1;
  if WaitingForKey then Wait:=16 else Wait:=EnsureRange(Timeout,0,16);
  Pending:=True;
  Kernel.Delay(1);
  DX:=Host.DX; DY:=Host.DY; Keys:=Host.Buttons;
  if (Classic or Layout) and FirstMouse and (Keys>=0) then begin
    Inc(DX,W div 2); Dec(DY,H-1-H div 2); FirstMouse:=False
  end;
  Key:=Host.Key; Host.Key:=0;
  GotKey:=GotKey or (Key=128) or ((Classic or CDS) and (Key=13));
  GotClick:=GotClick or (Keys=1);
  Result:=not Host.Quit
end;

{$I dwndpaper.inc}

procedure Configure(T: TExTask; G: TCodeGraph);
const Fonts: array[0..4] of string=('bcPM.fnt','bcDesk1.fnt','bcDesk2.fnt','bcSpec.fnt','bcMain.plf');
      Ped: array[0..3] of string=('ped.tools','ped_c.bmf','ped_signs.bmf','dip18.mdl');
var Root,Name: string; Paper: TBytes;
  procedure CopyAsset(const Folder,Name: string);
  var Data: TBytes; Font: ICell;
  begin
    with TFileStream.Create(Root+Folder+'/'+LowerCase(Name),fmOpenRead) do
    try
      SetLength(Data,Size); ReadBuffer(Data[0],Size)
    finally Free end;
    if Name='bcSpec.fnt' then begin
      Font:=DecodeFont(Data);
      if Font=nil then raise Exception.Create('Invalid bcSpec.fnt');
      FontOf(Font).ClearAbsentCells;
      Data:=FontOf(Font).Encode
    end;
    if T.Files.CreateData(Name,Data,Length(Data))<>K_ok then raise Exception.Create(Name)
  end;
begin
  if Panel.Piano then G.GameTone:=@Panel.PlayTone;
  if Panel.Piano or Panel.Perc then begin G.GraphPump:=@Panel.Poll; Exit end;
  if Panel.Labtam or Panel.TED then begin G.LegacyPump:=@Panel.ReadLabKey; Exit end;
  if Panel.Classic or Panel.CadDisk then begin
    T.Env.Put('FNT','.'); T.Env.Put('ETC','.'); T.Env.Put('CPD','mou0');
    G.GraphPump:=@Panel.Poll;
    Exit
  end;
  if Panel.Viewer and (ParamStr(ParamCount)<>'sr71') then begin
    G.GraphPump:=@Panel.Poll;
    Exit
  end;
  Root:=ExpandFileName(ExtractFilePath(ParamStr(0))+'../../../src/');
  if (T.Files.MakeDir('/graph',False,$FA0)<>K_ok) or (T.Files.ChDir('/graph')<>K_ok) then
    raise Exception.Create('Cannot open guest directory');
  if Panel.Viewer then begin
    CopyAsset('users/leo/3d3','sr71.objg1');
    G.GraphPump:=@Panel.Poll;
    Exit
  end;
  if Panel.WindowDemo then begin
    Name:='';
    if Panel.Smoke then Name:=ParamStr(4) else Name:=ParamStr(3);
    Paper:=WindowPaper(Name);
    if T.Files.CreateData('paper.raw',Paper,Length(Paper))<>K_ok then
      raise Exception.Create('Cannot load wallpaper')
  end;
  CopyAsset('fnt','FONT10.fnt');
  CopyAsset('sys/graph','PM.fnt');
  for Name in Fonts do
    CopyAsset('users/bCad',Name);
  for Name in Ped do
    CopyAsset('users/eugene/ped-exciv',Name);
  if ParamStr(2)='fed.536.pas' then CopyAsset('users/cds/cds','ped_p.bmf');
  T.Env.Put('FNT','.'); T.Env.Put('ETC','.'); T.Env.Put('CPD','mou0');
  G.GraphPump:=@Panel.Poll
end;

var RawDisk: TXDFileSystem; Disk: IExVolume; OutputPath,OutputExt: string; K: TExKernel; L: TExLoader; Args: TStringArray; I: Integer;
begin
  {$ifdef Darwin}
  SetExceptionMask([exInvalidOp,exDenormalized,exZeroDivide,exOverflow,exUnderflow,exPrecision]);
  {$endif}
  Panel:=TPanel.Create;
  { Each pixel of a falling block takes one 50 Hz tick. The manual
    clock skips directly to the next timer when no task is runnable. }
  Panel.Blocks:=Pos('tetris.',ParamStr(2))=1;
  if Panel.Blocks then K:=TExKernel.Create(clockHost)
  else K:=TExKernel.Create;
  try
    Args:=nil;
    Panel.Kernel:=K;
    ConfigureGraph:=@Configure;
    Panel.Classic:=(ParamStr(2)='ped.726.pas') or (ParamStr(2)='ped.727.pas') or
                   (ParamStr(2)='ped.728.pas');
    Panel.Vector:=(ParamStr(2)='ve.749.pas') or (ParamStr(2)='ve.759.pas');
    Panel.Labtam:=Panel.Vector or (ParamStr(2)='ped.731.pas') or (ParamStr(2)='ped.734.pas') or
                  (ParamStr(2)='ped.738.pas') or (ParamStr(2)='ped.742.pas') or
                  (ParamStr(2)='ped.746.pas');
    Panel.CDS:=ParamStr(2)='cds.790.pas';
    Panel.Project:=(ParamStr(2)='pwb.271.pas') and (ParamStr(3)='--project');
    Panel.Viewer:=Pos('gc11.',ParamStr(2))=1;
    Panel.CadMenu:=ParamStr(2)='bcad.473.pas';
    Panel.Compass:=ParamStr(2)='t.197.pas';
    Panel.Robot:=(Pos('robot.',ParamStr(2))=1) or (Pos('r2.',ParamStr(2))=1);
    Panel.Piano:=Pos('piano.',ParamStr(2))=1;
    Panel.Perc:=Pos('perc.',ParamStr(2))=1;
    Panel.Chess:=Pos('chess.',ParamStr(2))=1;
    Panel.TED:=ParamStr(2)='t.797.pas';
    Panel.FontDisk:=(ParamStr(3)='--font') and
      ((Copy(ParamStr(2),1,4)='fed.') or (Copy(ParamStr(2),1,3)='pf.') or
       (Copy(ParamStr(2),1,4)='pfe.'));
    Panel.BitmapFont:=ParamStr(2)='fed.536.pas';
    Panel.StrokeFont:=Copy(ParamStr(2),1,2)='pf';
    Panel.Cave:=Pos('cave.',ParamStr(2))=1;
    Panel.Udav:=Pos('udav.',ParamStr(2))=1;
    Panel.Runner:=Pos('lr.',ParamStr(2))=1;
    Panel.WindowDemo:=ParamStr(2)='dwnd.831.pas';
    Panel.MenuDemo:=ParamStr(2)='dpm.830.pas';
    Panel.Orbit:=ParamStr(2)='orbit.827.pas';
    Panel.Layout:=ParamStr(2)='te.816.pas';
    Panel.ArchiveDisk:=Panel.Cave or Panel.Udav or Panel.Runner or Panel.Blocks or Panel.Layout;
    Panel.CadDisk:=Panel.ArchiveDisk or Panel.Robot or Panel.FontDisk or Panel.CDS or (ParamStr(2)='t.794.pas') or Panel.Project;
    Panel.Copper:=Panel.CDS and (ParamStr(3)='--smoke-copper');
    Panel.ImportMDL:=Panel.CDS and (ParamStr(3)='--smoke-mdl');
    Panel.NewModel:=(Panel.Classic or Panel.CDS) and (ParamStr(3)='--smoke-new');
    I:=3+Ord(Panel.FontDisk or Panel.Project);
    Panel.Route:=Panel.Project and (ParamStr(I)='--smoke-route');
    Panel.Erase:=Panel.Project and (ParamStr(I)='--smoke-erase');
    Panel.OtherLayer:=Panel.Project and (ParamStr(I)='--smoke-layer');
    Panel.Smoke:=Panel.OtherLayer or Panel.Route or Panel.Erase or Panel.Copper or Panel.NewModel or Panel.ImportMDL or (ParamStr(I)='--smoke');
    Panel.FirstMouse:=True;
    Inc(I,Ord(Panel.Smoke));
    if Panel.Classic or Panel.Labtam or Panel.CadDisk then begin
      if ParamCount>I+Ord(Panel.Labtam)+Ord(Panel.Vector)+Ord(Panel.CadDisk) then raise Exception.Create('unexpected arguments after output image');
      OutputPath:=ParamStr(I);
      if (OutputPath='') and (Panel.Robot or Panel.ArchiveDisk) then
        OutputPath:=ExtractFilePath(ParamStr(0))+ParamStr(2)+'-'+FormatDateTime('yyyymmdd-hhnnss-zzz',Now)+'.dsk';
      if OutputPath='' then
        OutputPath:=ExtractFilePath(ParamStr(0))+'ped-'+FormatDateTime('yyyymmdd-hhnnss',Now)+'.dsk';
      if FileExists(OutputPath) then raise Exception.Create('output already exists: '+OutputPath);
      Inc(I)
    end;
    { The archive boards start against a wall on the right. }
    Panel.StartLeft:=(Panel.Cave and (ParamStr(I)='22')) or
                     (Panel.Udav and ((ParamStr(I)='0') or (I>ParamCount)));
    if Panel.Smoke and Panel.Robot then begin
      { Allow horizontal travel in both directions. The third field
        also needs vertical travel and both turns at the corner. }
      Panel.RobotKeys:='RR5LLLL5';
      if ParamStr(I)='3' then Panel.RobotKeys:=Panel.RobotKeys+'RRDD5UUUU5RU5RRDD5';
      Panel.RobotKeys:=Panel.RobotKeys+' '
    end;
    Panel.PCBName:='ee';
    if Panel.CDS and Panel.Smoke and (I<=ParamCount) then begin
      Panel.PCBName:=ParamStr(I); Inc(I)
    end;
    if Panel.FontDisk then begin
      if Panel.BitmapFont then OutputExt:='.bmf'
      else if Panel.StrokeFont then OutputExt:='.plf' else OutputExt:='.fnt';
      if (I<>ParamCount) or (Length(ParamStr(I))>31) or
         (ExtractFileExt(ParamStr(I))<>OutputExt) then
        raise Exception.Create('Expected a guest font file ending in '+OutputExt)
    end;
    RawDisk:=TXDFileSystem.Create(ParamStr(1),True);
    Disk:=RawDisk;
    while I<=ParamCount do begin
      SetLength(Args,Length(Args)+1); Args[High(Args)]:=ParamStr(I); Inc(I)
    end;
    L:=TExLoader.Create;
    try
      L.Volume:=Disk;
      L.User:=PackUser(2,0,True);
      RegisterOptional(L);
      L.Start(K,ParamStr(2),0,nil,Args)
    finally L.Free end;
    while K.Step do if Panel.Pending then Panel.DispatchGUI;
    if K.LiveCount<>0 then raise Exception.Create('Application blocked');
    if Panel.Classic or Panel.Labtam or Panel.CadDisk then begin
      RawDisk.SaveNew(OutputPath);
      WriteLn('Saved ',OutputPath)
    end;
    if Panel.Smoke then begin
      if Panel.Orbit and (Panel.Ink<20000) then raise Exception.Create('Incomplete orbit plot');
      if Panel.Chess and ((Panel.PlayerMove<10) or (Panel.Reply<10)) then
        raise Exception.CreateFmt('Missing chess moves (%d,%d)',[Panel.PlayerMove,Panel.Reply]);
      if Panel.Perc and (Panel.Ink<=Panel.FirstInk) then raise Exception.Create('No growth');
      if Panel.Piano and not Panel.Played then raise Exception.Create('Piano tone missing');
      if Panel.Viewer or Panel.CadMenu or Panel.Compass or Panel.ArchiveDisk or Panel.WindowDemo or Panel.MenuDemo then begin
        if Panel.ArchiveDisk or Panel.WindowDemo or Panel.MenuDemo then Panel.Changed:=Panel.PeakChange;
        WriteLn('Changed pixels=',Panel.Changed,' ink=',Panel.Ink);
        if Panel.Changed=0 then raise Exception.Create('Display unchanged')
      end else if Panel.Robot or Panel.Piano or Panel.Perc or Panel.Chess then begin
        if Panel.Ink<200 then raise Exception.CreateFmt('Empty display (%d frames)',[Panel.Frames])
      end else if (Panel.Ink<200) or not (Panel.Labtam or Panel.TED or Panel.StrokeFont or Panel.GotClick) or not (Panel.GotKey or Panel.FontDisk) then
        raise Exception.CreateFmt('SDL smoke failed (%d frames, %d pixels)',[Panel.Frames,Panel.Ink]);
      WriteLn(ParamStr(2),' SDL OK ',Panel.W,'x',Panel.H,' pixels=',Panel.Ink)
    end
  finally K.Free; Panel.Host.Free; Panel.Free end
end.
