unit ExArmFormat;
{$mode objfpc}{$H+}
interface

const
  ArmMagic = $314D5241; { ARM1, little endian }
  ArmABI = 4; { Bump when TArmApi, TDirectContext or module slots change. }
  ArmCLI = 1;
  ArmAOT = 2;

type
  { All sizes and offsets are bytes. The image starts at address zero at
    link time. A sorted table of ABS32 offsets and optional metadata follow. }
  TArmHeader = packed record
    Magic, ABI, Kind, ImageSize, TextSize, Entry, RelocCount, MetaSize: LongWord;
    Checksum: LongWord; { FNV-1a over the file with this field set to zero }
  end;
  { Followed by ImportCount module numbers and the data after its 64-byte
    zero prefix. The kernel supplies the name and the expected imports. }
  TArmMeta = packed record
    Slot, Pool, Procs, Multi, Extra, Globals, ImportCount: LongWord;
  end;

implementation
end.
