unit ExArmModel;
{$mode objfpc}{$H+}
interface

{ ModelIO revision 22. References are invocation-local object numbers,
  zero is NIL. No list indices internal to the runtime cross the SVC. }
const
  moOpen = 100;
  moSave = 101;
  moFetch = 102;
  moNext = 103;
  moPinAt = 104;
  moSetPin = 105;
  moUnlink = 106;
  moTie = 107;
  moNewPin = 108;
  moConnect = 109;
  moPosition = 110;
  moAttributes = 111;
  moLocation = 112;
  moStart = 113;
  moAdvance = 114;
  moRemove = 115;
  moAppend = 116;

  mtSignal = 0;
  mtPin = 1;
  mtExternalPin = 2;
  mtChip = 3;
  mtChipType = 4;

type
  TModelName = array[0..16] of AnsiChar; { 16 KOI8-R bytes and a terminator }
  TModelNode = record
    Id,Tag,No,Signal,Chip,ChipType,X,Y,R,Bits: LongInt;
    Name: TModelName;
  end;
  TModelSegment = record
    X1,Y1,X2,Y2,Size,ViasSize,Layer,Fixed: LongInt;
  end;

implementation
end.
