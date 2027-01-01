unit ExArmGui;
{$mode objfpc}{$H+}
interface

{ SysGui uses R0 for the operation, R1/R2 for integer operands and R3 for
  one caller-owned buffer. The window and the graphics driver are per task. }
const
  guiGame = 1;
  guiWindow = 2;
  guiBoard = 3;
  guiPoll = 4;
  guiFrame = 5;
  guiCaption = 6;
  guiMonitor = 7;
  guiSurface = 8;
  guiPattern = 9;
  guiLabel = 10;
  guiEllipse = 11;
  guiPresent = 12;
  guiMotion = 13;
  guiClick = 14;
  guiEdit = 15;
  guiRender = 16;
  guiSave = 17;
  guiInk = 18;
  guiBoardState = 19;
  { guiIndexedFrame takes 16 ARGB words followed by one byte per pixel
    in top-to-bottom scan order. guiShowTone takes the period in R1. }
  guiIndexedFrame = 20;
  guiShowTone = 21;
  { Open an 800 x 300 Labtam panel (480 x 360 for CDS and early PED) with fixed resources.
    R1 selects the group. R2 and R3 must be zero. }
  guiGameResources = 22;
  { Finish a panel and resume the console within the same invocation. }
  guiClosePanel = 23;
  { Synchronize the relative mouse after a panel moves its software cursor.
    R1 and R2 are panel coordinates, measured from the bottom left. }
  guiWarp = 24;
  tilesRobot = 1;
  tilesCave = 2;
  tilesUdav = 3;
  tilesChess = 4;
  tilesLR = 5;
  tilesTetris = 6;
  tilesPed = 7;
  tilesCds = 9;
  tilesVector = 10;
  tilesEarlyPed = 11;
  boardView = 506;

type
  TGuiPalette = array[0..15] of Cardinal;
  TGuiInput = record
    Key,DX,DY,Buttons: LongInt;
    Time: QWord;
  end;
  TGuiWindow = record
    X,Y,W,H,ButtonX,ButtonY,ButtonW,ButtonH: LongInt;
    LabelText: string[60];
  end;
  TGuiSurface = record
    Width,Height,Pressed: LongInt;
  end;
  TBoardView = record
    Mode,MouseX,Selected,Net,Picked,Tool,PanStep: LongInt;
    ToolMask: Cardinal;
  end;
  TBoardOperation = (boPick,boPlace,boExtend,boCancel,boPanX,boPanY,boFit,boLayer,boIsolate,
    boModify,boFix,boTool,boCenter,boScale,boMove,boTurn,boRoute,boUndo);
  TBoardAction = (baNone,baCancel,baUp,baDown,baRight,baLeft,baFit,baSolder,
    baComponent,baIsolate,baVia,baDelete,baEdit,baFix,baPrevious,baNext,
    baZoomIn,baZoomOut,baMove,baRotate,baRoute,baUndo,baSave);

function BoardAction(Key: LongInt): TBoardAction;

implementation

function BoardAction(Key: LongInt): TBoardAction;
begin
  if Key in [65..90] then Inc(Key,32);
  case Key of
    27: Result:=baCancel;
    128: Result:=baUp;
    129: Result:=baDown;
    130: Result:=baRight;
    131: Result:=baLeft;
    Ord('0'): Result:=baFit;
    Ord('1'): Result:=baSolder;
    Ord('2'): Result:=baComponent;
    Ord('v'): Result:=baIsolate;
    Ord('i'): Result:=baVia;
    136: Result:=baDelete;
    Ord('e'): Result:=baEdit;
    Ord('u'): Result:=baFix;
    Ord('['): Result:=baPrevious;
    Ord(']'): Result:=baNext;
    Ord('+'),Ord('='): Result:=baZoomIn;
    Ord('-'): Result:=baZoomOut;
    Ord('m'): Result:=baMove;
    Ord('r'): Result:=baRotate;
    Ord('t'): Result:=baRoute;
    Ord('z'): Result:=baUndo;
    Ord('s'): Result:=baSave;
    else Result:=baNone
  end
end;
end.
