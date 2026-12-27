    { Values use the same scratch lifetime as GetEnv. Parsed task arguments
      include name=value bindings that are absent from Words. }
    ArgumentNumber: function(C: Pointer; Key: PAnsiChar; out Value: LongInt): LongBool; cdecl;
    ArgumentValue: function(C: Pointer; Key: PAnsiChar; out Text: PAnsiChar; out Size: LongInt): LongBool; cdecl;
