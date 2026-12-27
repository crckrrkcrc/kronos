unit ExHidApi;
{$mode objfpc}{$H+}
interface

{ One private mailbox in the HID task. The first 8 bytes are an input
  snapshot. The kernel consumes only the checked events or mouse fields. }
type
  TKeyEvents = array[0..5] of Integer;
  PHidReport = ^THidReport;
  THidReport = record
    Report: array[0..7] of Byte;
    Events: TKeyEvents;
    Count,DX,DY,Buttons: Integer;
    Previous: array[0..5] of Byte;
    CapsLock: Boolean;
  end;

implementation
end.
