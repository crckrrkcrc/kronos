const
  { Task argument data. The module owns its MX word table, while task
    tokens remain available to commands sharing the environment. }
  ArgCount = 100;
  ArgWord = 101;
  ArgFlag = 102;
  ArgValue = 103;
  ArgScan = 104;
  ArgSpace = 105;
  ArgReset = 106;
  ArgRange = 107;
  ArgLength = 108;
  ArgText = 109;
  ArgTakeWord = 110;
  ArgNumber = 111;
  ArgTakeNumber = 112;

  { Directory cursors belong to one task. Only indices cross the boundary. }
  WalkCreate = 120;
  WalkAdvance = 121;
  WalkClose = 122;
  WalkPath = 123;
  WalkFile = 124;
  WalkMode = 125;
  WalkRead = 126;
  WalkReset = 127;
  WalkFree = 128;
  WalkDir = 129;
  WalkRelative = 130;
  WalkBase = 131;
  WalkSize = 132;
