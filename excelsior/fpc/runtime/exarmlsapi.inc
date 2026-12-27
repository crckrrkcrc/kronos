    { Directory walks return KOI8-R names valid until the next ListMx call.
      Operations and flat, pointer-free attribute records are in ExArmLs. }
    ListMx: function(C: Pointer; Operation,Value: LongInt; Buffer: Pointer): LongInt; cdecl;
