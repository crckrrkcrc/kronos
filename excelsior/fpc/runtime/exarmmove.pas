unit ExArmMove;
{$mode objfpc}{$H+}
interface

{ MoveOp uses the same path fields as TCopyRequest. Value is the hidden
  bit for the new entry. mmInfo reads only Source. }
const
  mmRename = 0;
  mmLink = 1;
  mmInfo = 2;

implementation
end.
