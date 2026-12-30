unit ExArmLegacy;
{$mode objfpc}{$H+}
interface

{ FileOp on a single, invocation-local BIO stream. Transfers return the
  byte count or a negative defErrors code. Other operations return a status,
  except for lgSize and lgPosition which return byte offsets. }
const
  lgCreate = 150;    { An empty path creates an unlinked temporary file. }
  lgUpdate = 151;
  lgWrite = 152;
  lgPublish = 153;
  lgClose = 154;
  lgReserve = 155;
  lgSetSize = 156;
  lgSeek = 157;
  lgSize = 158;
  lgLine = 159;
  lgPosition = 160;
  lgCut = 161;
  lgRead = 162;

implementation
end.
