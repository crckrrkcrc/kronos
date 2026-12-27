unit UsrPed;
{$mode objfpc}{$H+}{$B-}
interface
implementation
uses ExArmApi, ExArmGui;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var
  Event: TGuiInput;
  Buttons: Integer;
  Changed: Boolean;
  Action: TBoardAction;
  State: TBoardView;

  procedure Request(Operation: TBoardOperation; Value: Integer=0);
  begin
    Api.Gui(guiEdit,Ord(Operation),Value,nil)
  end;

  procedure Click;
  begin
    Api.Gui(guiBoardState,0,0,@State);
    if State.MouseX>=boardView then Exit;
    case State.Mode of
      0: Request(boPick);
      1: Request(boPlace);
      2: Request(boExtend,0)
    end
  end;

  procedure Edit(A: TBoardAction);
  var I,Tool,Step: Integer;
  begin
    Api.Gui(guiBoardState,0,0,@State);
    case A of
      baCancel: Request(boCancel);
      baUp,baDown,baRight,baLeft: begin
        Step:=State.PanStep;
        if A in [baUp,baLeft] then Step:=-Step;
        if A in [baUp,baDown] then Request(boPanX,Step)
        else Request(boPanY,Step)
      end;
      baFit: Request(boFit);
      baSolder,baComponent: Request(boLayer,1+Ord(A=baComponent));
      baIsolate: Request(boIsolate);
      baVia: if State.Mode=2 then Request(boExtend,1);
      baDelete,baEdit: if (State.Mode=0) and (State.Net>=0) and (State.Picked>=0) then
        Request(boModify,Ord(A=baDelete));
      baFix: Request(boFix);
      baPrevious,baNext: begin
        if A=baPrevious then Step:=-1 else Step:=1;
        for I:=1 to 32 do begin
          Tool:=(State.Tool+I*Step) and 31;
          if State.ToolMask and (Cardinal(1) shl Tool)<>0 then begin
            Request(boTool,Tool); Break
          end
        end
      end;
      baZoomIn: begin
        if State.MouseX<boardView then Request(boCenter);
        Request(boScale,1)
      end;
      baZoomOut: Request(boScale,-1);
      baMove: if State.Selected>=0 then Request(boMove);
      baRotate: if State.Mode=1 then Request(boTurn);
      baRoute: if State.Net>=0 then Request(boRoute);
      baUndo: Request(boUndo)
    end
  end;
begin
  Api.Gui(guiBoard,0,0,nil);
  Api.Gui(guiRender,0,0,nil);
  Buttons:=0;
  repeat
    Changed:=Api.Gui(guiPoll,100,0,@Event)<>0;
    if Event.Key<0 then Exit;
    if Changed then begin
      Api.Gui(guiMotion,Event.DX,Event.DY,nil);
      if (Event.Buttons and 1<>0) and (Buttons and 1=0) then
        Click;
      Buttons:=Event.Buttons
    end;
    if Event.Key<>0 then begin
      Action:=BoardAction(Event.Key);
      if Action=baSave then begin Api.Gui(guiSave,0,0,nil); Exit end;
      if Action<>baNone then Edit(Action);
      Changed:=True
    end;
    if Changed then Api.Gui(guiRender,0,0,nil)
  until False
end;
end.
