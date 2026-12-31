  type arr6   = array [1..6]   of Integer;
       arr16  = array [1..16]  of Integer;
       arr10  = array [1..10]  of Integer;
       arr100 = array [1..100] of Integer;

  const
       Jbig=10000;
      Jvbig=30000;

  var Board,Pboard: array [1..120] of Integer;

      Mypce,Mytype: arr16; Myval: arr6; Mymen,Myqn,Mykg: Integer;
      Ispce,Istype: arr16; Isval: arr6; Ismen,Isqn,Iskg: Integer;
      Matbal,Lev: Integer;

      ink : arr16;
      fld : arr100;
      kent: arr100;
      ijk : arr10;
      pri : arr6;

      Ngame,Limit: Integer;
      mark: array[1..256] of Integer;
      Nmove: Integer;

      Moves: array [1..256,1..4] of Integer;

  procedure Initialise;
    procedure CopyVector(var Dest: array of Integer; const Src: array of Integer);
    var I: Integer;
    begin
      for I:=0 to High(Dest) do Dest[I]:=Src[I]
    end;

    const
      _ink: array[1..16] of Integer = (-9,-11,9,11,1,10,-1,-10,8,12,19,21,-8,-12,-19,-21);
      _board: array[1..120] of Integer = (1111,1111,1111,1111,1111,1111,1111,1111,1111,1111
                ,1111,1111,1111,1111,1111,1111,1111,1111,1111,1111
                ,1111,  50,  33,  35,  90, 900,  35,  33,  50,1111
                ,1111,  10,  10,  10,  10,  10,  10,  10,  10,1111
                ,1111,   0,   0,   0,   0,   0,   0,   0,   0,1111
                ,1111,   0,   0,   0,   0,   0,   0,   0,   0,1111
                ,1111,   0,   0,   0,   0,   0,   0,   0,   0,1111
                ,1111,   0,   0,   0,   0,   0,   0,   0,   0,1111
                ,1111, -10, -10, -10, -10, -10, -10, -10, -10,1111
                ,1111, -50, -33, -35, -90,-900, -35, -33, -50,1111
                ,1111,1111,1111,1111,1111,1111,1111,1111,1111,1111
                ,1111,1111,1111,1111,1111,1111,1111,1111,1111,1111);

       _mypce: array[1..16] of Integer = (36,35,23,28,34,37,24,27,25,22,29,33,38,32,39,26);
       _mytype: array[1..16] of Integer = (6, 6, 4, 4, 6, 6, 3, 3, 1, 2, 2, 6, 6, 6, 6, 5);

       _myval: array[1..6] of Integer = (90,50,35,33,900,10);

       _ispce: array[1..16] of Integer = (86,85,93,98,84,87,94,97,95,92,99,83,88,82,89,96);

       _istype: array[1..16] of Integer = (6, 6, 4, 4, 6, 6, 3, 3, 1, 2, 2, 6, 6, 6, 6, 5);
       _isval: array[1..6] of Integer = (-90,-50,-35,-33,-900,-10);
       _kent: array[1..100] of Integer = (0, 0, 0, 0, 0, 0, 0, 0, 0, 0
                  , 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
                  , 0, 0, 1, 2, 3, 3, 2, 1, 0, 0
                  , 0, 1, 3, 4, 5, 5, 4, 3, 1, 0
                  , 0, 2, 4, 6, 7, 7, 6, 4, 2, 0
                  , 0, 3, 5, 7, 8, 8, 7, 5, 3, 0
                  , 0, 3, 5, 7, 8, 8, 7, 5, 3, 0
                  , 0, 2, 4, 6, 7, 7, 6, 4, 2, 0
                  , 0, 1, 3, 4, 5, 5, 4, 3, 1, 0
                  , 0, 0, 1, 2, 3, 3, 2, 1, 0, 0);

        _pri: array[1..6] of Integer = (2,0,3,4,0,1);
        _ijk: array[1..10] of Integer = (10,8,2,0,0,0,0,0,0,0);

  var i: Integer;
  begin
    for i:=1 to High(fld) do begin fld[i]:=0 end;
    Ismen:=16; Isqn:=1; Iskg:=1;
    Mymen:=16; Myqn:=1; Mykg:=1;
    Ngame:=0;  Limit:=1090; Matbal:=0; Nmove:=0;
    CopyVector(ink,_ink);
    CopyVector(Board,_board);
    CopyVector(Mypce,_mypce);
    CopyVector(Mytype,_mytype);
    CopyVector(Myval,_myval);
    CopyVector(Ispce,_ispce);
    CopyVector(Istype,_istype);
    CopyVector(Isval,_isval);
    CopyVector(kent,_kent);
    CopyVector(pri,_pri);
    CopyVector(ijk,_ijk);
    Pboard:=Board;
  end;

  { The two enumerators mutate the board while yielding a move. Passing
    the same state back undoes it before the next candidate. The original
    ipt, ifn, kc, next and ip fields intentionally persist across calls. }
  procedure Wmove(var man,jv,lsq,nsq,kon,ipt,ifn,kc,next,ip,more: Integer;
                  kp: Integer);

    var name: Integer;  NextPiece: Boolean;

    procedure p37;
    begin
      Mypce[man]:=nsq;  Board[lsq]:=0;   Board[nsq]:=jv;  Matbal:=Matbal-kon
    end;

    procedure p51;
    begin
      Matbal:=Matbal+Myval[1]-Myval[6];
      jv:=Myval[1];     Mytype[man]:=1;  ip:=1;  p37
    end;

    function p10: Boolean;
    begin
      repeat
        ipt:=ipt+1;
        if ipt>ifn then begin NextPiece:=True; Exit(False) end;
        kc:=ink[ipt];   nsq:=lsq+kc;   kon:=Board[nsq]
      until kon<=0;
      if (kon<0) or ((kon=0) and (kp<=0)) then begin
        p37; Exit(True)
      end;
      Exit(False)
    end;

    function p24: Boolean;
    begin
      repeat
        ipt:=ipt+1;
        if ipt>ifn then begin NextPiece:=True; Exit(False) end;
        nsq:=lsq+ink[ipt]; kon:=Board[nsq]
      until kon<=0;
      if (kon<0) or ((kon=0) and (kp<=0)) then begin
        p37; Exit(True)
      end;
      Exit(False)
    end;

    function p29: Boolean;
    begin
      while True do begin
        ipt:=ipt+1;
        if (ipt>4) then begin NextPiece:=True; Exit(False) end;
        if ipt<2 then begin
          nsq:=lsq+10;  kon:=Board[nsq];
          if kon=0 then begin
            if nsq>=90 then begin p51; Exit(True) end;
            if kp <=0  then begin p37; Exit(True) end else begin Break end;
          end else begin
            ipt:=2;
          end;
        end else if ipt=2 then begin
          if lsq<=40 then begin
            nsq:=lsq+20;  kon:=Board[nsq];
            if kon=0 then begin
              if kp<=0 then begin p37; Exit(True) end else begin Break end;
            end;
          end;
        end else begin
          nsq:=lsq+ink[ipt];  kon:=Board[nsq];
          if kon<0 then begin
            if nsq<90 then begin p37 end else begin p51 end;
            Exit(True)
          end;
        end;
      end;
      Exit(False)
    end;

    var ret: Boolean;

  begin
    if man>0 then begin
      if ip>0 then begin
        Matbal:=Matbal-Myval[1]+Myval[6];
        jv:=Myval[6];  Mytype[man]:=6;  ip:=0;
      end;
      Mypce[man]:=lsq;  Board[lsq]:=jv;  Board[nsq]:=kon;
      Matbal:=Matbal+kon;
      if more<=0 then Exit;
      NextPiece:=False;
    end else begin
      ip:=0;  more:=1;  NextPiece:=True;
    end;

    while True do begin

      while not NextPiece do begin
        if next<0 then begin
          if kon=0 then begin
            nsq:=nsq+kc;  kon:=Board[nsq];
            if kon<=0 then begin
              if (kon<0) or ((kon=0) and (kp<=0)) then begin p37; Exit end;
            end else begin
              if p10 then begin Exit end
            end
          end else begin
            if p10 then begin Exit end
          end;
        end else if next=0 then begin
          if p24 then begin Exit end
        end else begin
          if p29 then begin Exit end
        end;
      end;
      NextPiece:=False;

      repeat
        man:=man+1;
        if man>Mymen then begin more:=-1; Exit end;
        lsq:=Mypce[man];  jv:=Board[lsq];  name:=Mytype[man]
      until jv=Myval[name];
      case name of
      1: begin
          ipt:=0; ifn:=8;  next:=-1; ret:=p10;
      end;
      2: begin
          ipt:=4; ifn:=8;  next:=-1; ret:=p10;
      end;
      3: begin
          ipt:=0; ifn:=4;  next:=-1; ret:=p10;
      end;
      4: begin
          ipt:=8; ifn:=16; next:=0;  ret:=p24;
      end;
      5: begin
          ipt:=0; ifn:=8;  next:=0;  ret:=p24;
      end;
      6: begin
          ipt:=0;          next:=1;  ret:=p29;
      end; end;
      if ret then Exit;
    end;
  end;

  procedure Bmove(var man,jv,lsq,nsq,kon,ipt,ifn,kc,next,ip,more: Integer;
                      kp: Integer);

    var name: Integer; NextPiece: Boolean;

    procedure p37;
    begin
      Ispce[man]:=nsq;
      Board[lsq]:=0;   Board[nsq]:=jv;   Matbal:=Matbal-kon
    end;

    procedure p51;
    begin
      Matbal:=Matbal+Isval[1]-Isval[6];
      jv:=Isval[1];    Istype[man]:=1;   ip:=1;   p37
    end;

    function p10: Boolean;
    begin
      repeat
        ipt:=ipt+1;
        if ipt>ifn then begin NextPiece:=True; Exit(False) end;
        kc:=ink[ipt];   nsq:=lsq+kc;   kon:=Board[nsq]
      until (kon>=0) and (kon<1000);
      if ((kon>0) and (kon<1000) or (kon=0) and (kp<=0)) then begin
        p37; Exit(True)
      end;
      Exit(False)
    end;

    function p24: Boolean;
    begin
      repeat
        ipt:=ipt+1;
        if ipt>ifn then begin NextPiece:=True; Exit(False) end;
        nsq:=lsq+ink[ipt];
        kon:=Board[nsq]
      until (kon>=0) and (kon<1000);
      if ((kon>0) and (kon<1000) or (kon=0) and (kp<=0)) then begin
        p37; Exit(True)
      end;
      Exit(False)
    end;

    function p29: Boolean;
    begin
      while True do begin
        ipt:=ipt+1;
        if ipt>4 then begin NextPiece:=True; Exit(False) end;
        if ipt<2 then begin
          nsq:=lsq-10;  kon:=Board[nsq];
          if kon=0 then begin
            if nsq<=30 then begin p51; Exit(True) end;
            if kp<=0 then begin p37; Exit(True) end else begin Break end;
          end else begin
            ipt:=2;
          end;
        end else if ipt=2 then begin
          if lsq>=80 then begin
            nsq:=lsq-20;  kon:=Board[nsq];
            if kon=0 then begin
              if kp<=0 then begin p37; Exit(True) end else begin Break end;
            end;
          end;
        end else begin
          nsq:=lsq-ink[ipt];  kon:=Board[nsq];
          if (kon>0) and (kon<1000) then begin
            if nsq<=30 then begin p51 end else begin p37 end;
            Exit(True)
          end;
        end;
      end;
      Exit(False)
    end;

    var ret: Boolean;

  begin
    if man>0 then begin
      if ip>0 then begin
        Matbal:=Matbal-Isval[1]+Isval[6];
        jv:=Isval[6];    Istype[man]:=6;  ip:=0
      end;
      Ispce[man]:=lsq;  Board[lsq]:=jv;  Board[nsq]:=kon;  Matbal:=Matbal+kon;
      if more<=0 then Exit;
      NextPiece:=False;
    end else begin
      ip:=0;  more:=1;  NextPiece:=True;
    end;
    while True do begin

      while not NextPiece do begin
        if next<0 then begin
          if kon=0 then begin
            nsq:=nsq+kc;  kon:=Board[nsq];
            if (kon>=0) and (kon<1000) then begin
              if (kon>0) or ((kon=0) and (kp<=0)) then begin p37; Exit end
            end else begin
              if p10 then begin Exit end
            end
          end else begin
            if p10 then begin Exit end
          end;
        end else if next=0 then begin
          if p24 then begin Exit end
        end else begin
          if p29 then begin Exit end
        end;
      end ;

      NextPiece:=False;
      repeat
        man:=man+1;
        if man>Ismen then begin more:=-1; Exit end;
        lsq:=Ispce[man];  jv:=Board[lsq]; name:=Istype[man];
      until jv=Isval[name];
      case name of
      1: begin
          ipt:=0; ifn:=8;  next:=-1; ret:=p10;
      end;
      2: begin
          ipt:=4; ifn:=8;  next:=-1; ret:=p10;
      end;
      3: begin
          ipt:=0; ifn:=4;  next:=-1; ret:=p10;
      end;
      4: begin
          ipt:=8; ifn:=16; next:=0;  ret:=p24;
      end;
      5: begin
          ipt:=0; ifn:=8;  next:=0;  ret:=p24;
      end;
      6: begin
          ipt:=0;          next:=1;  ret:=p29;
      end; end;
      if ret then Exit;
    end;
  end;

  { Apply or rewind the candidate selected by the root search. }
  procedure Fmove(var jv,lsq,nsq,kon,nm,kastle,iprom,more: Integer);
    var i: Integer;
      man: Integer;
  begin
    if more>0 then begin
      if nm>0 then begin
        if kastle>0 then begin
          Board[26]:=Myval[5];
          Board[27]:=0;
          Board[28]:=0;
          Board[29]:=Myval[2];
          Check(Mymen>0);
          for i:=1 to Mymen do begin
            if Mypce[i]=28 then begin Mypce[i]:=26 end;
            if Mypce[i]=27 then begin Mypce[i]:=29 end;
          end;
        end else if kastle<0 then begin
          Board[22]:=Myval[2];
          Board[24]:=0;
          Board[25]:=0;
          Board[26]:=Myval[5];
          Check(Mymen>0);
          for i:=1 to Mymen do begin
            if Mypce[i]=24 then begin Mypce[i]:=26 end;
            if Mypce[i]=25 then begin Mypce[i]:=22 end;
          end;
        end else begin
          Check(Mymen>0);
          man:=1;
          while (man<Mymen) and (Mypce[man]<>nsq) do begin Inc(man) end;
          if iprom>0 then begin
            Matbal:=Matbal-Myval[1]+Myval[6];
            jv:=Myval[6];  Mytype[man]:=6;
          end;
          Mypce[man]:=lsq; Matbal:=Matbal+kon;
          Board[lsq]:=jv;  Board[nsq]:=kon;
        end
      end;
      nm:=nm+1;
      if nm>Nmove then begin more:=-1; Exit end;
    end;
    iprom:=0;    kastle:=0;  jv:=Moves[nm,1];
    if jv=0 then begin kastle:=1;
      Board[26]:=0;  Board[27]:=Myval[2];  Board[28]:=Myval[5];  Board[29]:=0;
      Check(Mymen>0);
      for i:=1 to Mymen do begin
        if Mypce[i]=26 then begin Mypce[i]:=28 end;
        if Mypce[i]=29 then begin Mypce[i]:=27 end;
      end;
      Exit
    end else if jv<0 then begin kastle:=-1;
      Board[22]:=0;  Board[24]:=Myval[5];  Board[25]:=Myval[2];  Board[26]:=0;
      Check(Mymen>0);
      for i:=1 to Mymen do begin
        if Mypce[i]=26 then begin Mypce[i]:=24 end;
        if Mypce[i]=22 then begin Mypce[i]:=25 end;
      end;
      Exit
    end else begin
      lsq:=Moves[nm,2];  nsq:=Moves[nm,3];  kon:=Moves[nm,4];
      Check(Mymen>0);
      man:=1;
      while (man<Mymen) and (Mypce[man]<>lsq) do begin Inc(man) end;
      if Mytype[man]=6 then begin
        if nsq>=90 then begin
          Matbal:=Matbal+Myval[1]-Myval[6];
          jv:=Myval[1];   Mytype[man]:=1;  iprom:=1;
        end;
      end;
      Mypce[man]:=nsq;  Board[lsq]:=0;   Board[nsq]:=jv;
      Matbal:=Matbal-kon;
      Exit
    end;
  end;

  { Mycas }
  { Append castling candidates before evaluating ordinary moves. }
  procedure Mycas;
  var man,jv,kon: Integer;
     more,kc,nx,ip: Integer;
   lsq,nsq,ipt,ifn: Integer;

  begin
    if (Myqn>0) and (Board[23]=0) and (Board[24]=0) and (Board[25]=0) then begin
      man:=0;
      while True do begin
        Bmove(man,jv,lsq,nsq,kon,ipt,ifn,kc,nx,ip,more,0);
        if more<=0 then Break;
        if (nsq>=24) and (nsq<=26) then begin more:=0 end;
      end;
      if more<0 then begin
        Check(Nmove<High(Moves));
        Inc(Nmove);  Moves[Nmove,1]:=-1;  mark[Nmove]:=40;
      end
    end;
    if (Mykg>0) and (Board[27]=0) and (Board[28]=0) then begin
      man:=0;
      while True do begin
        Bmove(man,jv,lsq,nsq,kon,ipt,ifn,kc,nx,ip,more,0);
        if more<=0 then Break;
        if (nsq>=26) and (nsq<=28) then begin more:=0 end;
      end;
      if more<0 then begin
        Check(Nmove<High(Moves));
        Inc(Nmove);  Moves[Nmove,1]:=0;  mark[Nmove]:=90;
      end
    end;
  end;

  procedure Iscas(var kastle,illcas: Integer);
  var jv,man: Integer;
    lsq,nsq,kon: Integer;
     ipt,ifn,kc: Integer;
     nx,ip,more: Integer;

        i: Integer;
  begin
    if kastle=0 then Exit;
    if kastle<0 then begin
      if Isqn<=0 then begin illcas:=1; Exit end;
      for i:=93 to 95 do begin
        if Board[i]<>0 then begin illcas:=1; Exit end
      end;
      man:=0;
      while True do begin
        Wmove(man,jv,lsq,nsq,kon,ipt,ifn,kc,nx,ip,more,0);
        if more=9 then begin illcas:=1; Exit end;
        if more<0 then Break;
        if (nsq>=94) and (nsq<=96) then begin more:=0 end;
      end;
      Board[92]:=0;
      Board[94]:=Isval[5];
      Board[95]:=Isval[2];
      Board[96]:=0;
      Check(Ismen>0);
      for i:=1 to Ismen do begin
        if Ispce[i]=96 then begin Ispce[i]:=94 end;
        if Ispce[i]=92 then begin Ispce[i]:=95 end;
      end;
      Exit
    end else begin
      if Iskg<=0 then begin illcas:=1; Exit end;
      for i:=97 to 98 do begin
        if Board[i]<>0 then begin illcas:=1; Exit end
      end;
      man:=0;
      while True do begin
        Wmove(man,jv,lsq,nsq,kon,ipt,ifn,kc,nx,ip,more,0);
        if more=0 then begin illcas:=1; Exit end;
        if more<0 then Break;
        if (nsq>=96) and (nsq<=98) then begin more:=0 end;
      end;
      Board[96]:=0;
      Board[97]:=Isval[2];
      Board[98]:=Isval[5];
      Board[99]:=0;
      Check(Ismen>0);
      for i:=1 to Ismen do begin
        if Ispce[i]=96 then begin Ispce[i]:=98 end;
        if Ispce[i]=99 then begin Ispce[i]:=97 end;
      end;
    end;
  end;

  { Rank initial moves. The original >= comparison breaks ties in
    favour of the last candidate and determines the opening move. }
  procedure Heur(var turnNo: Integer);
  var ki,kj,jt: Integer;
      man,ipr,jv,kon: Integer;
      kc2,nx2,ip2,jb: Integer;
     lsq,nsq,ipt,ifn: Integer;
     mytotal,istotal: Integer;
   kc,nx,ip,jv2,kon2: Integer;
           lsq2,nsq2: Integer;
           more,mor2: Integer;
   ipt2,ifn2,ibon,m2: Integer;

        inter,i,j,k,l: Integer;
  begin
    turnNo:=turnNo+1;
    if turnNo>=9 then begin
      if turnNo=9 then begin
        pri[5]:=1; pri[2]:=2; pri[6]:=3
      end;
      if Ngame<>1 then begin
        mytotal:=0;
        Check(Mymen>0);
        for i:=1 to Mymen do begin
          mytotal:=mytotal+Myval[Mytype[i]];
        end;
        if mytotal-Limit>0 then begin
          istotal:=0;
          Check(Ismen>0);
          for i:=1 to Ismen do begin
            istotal:=istotal+Isval[Istype[i]];
          end;
          if istotal+Limit>=0 then begin
            Ngame:=1; pri[1]:=1; pri[2]:=1; pri[5]:=4; pri[6]:=0;
          end;
        end else begin
          Ngame:=1; pri[1]:=1; pri[2]:=1; pri[5]:=4; pri[6]:=0;
        end;
      end;
      i:=1;
      while (i<=Ismen) and (Istype[i]<>5) do begin Inc(i) end;
      Check(i<=Ismen);
      ki:=Ispce[i];
      fld[ki]:=99;
      kj:=1;
      while (kj<=10) and (ki>10) do begin ki:=ki-10; kj:=kj+1 end;
      ipr:=0;
      while True do begin
        ipr:=ipr+1;
        if ipr>10 then Break;
        i:=ki-ipr;
        if i>0 then begin
          for l:=1 to 10 do begin fld[10*(l-1)+i]:=ijk[ipr] end;
        end;
        i:=ki+ipr;
        if i<=10 then begin
          for l:=1 to 10 do begin fld[10*(l-1)+i]:=ijk[ipr] end;
        end;
        j:=kj-ipr;
        if j>0 then begin
          for l:=1 to 10 do begin fld[10*(j-1)+l]:=ijk[ipr] end;
        end;
        j:=kj+ipr;
        if j<=10 then begin
          for l:=1 to 10 do begin fld[10*(j-1)+l]:=ijk[ipr] end;
        end;
      end;
    end;

    Nmove:=0;
    Mycas();
    man:=0;
    while True do begin
      Wmove(man,jv,lsq,nsq,kon,ipt,ifn,kc,nx,ip,more,0);
      if more<=0 then Break;
      Check(Nmove<High(Moves));
      Inc(Nmove);
      Moves[Nmove,1]:=jv;
      Moves[Nmove,2]:=lsq;
      Moves[Nmove,3]:=nsq;
      Moves[Nmove,4]:=kon;
      jt:=Mytype[man];
      mark[Nmove]:=pri[jt]*(kent[nsq]-kent[lsq]+fld[nsq]-fld[lsq]);
      ibon:=0;
      if jt-6>=0 then begin
        if kon=0 then begin
          if nsq-56=0 then begin
            if lsq-36=0 then begin
              ibon:=30;
              if (Board[65]=Isval[6]) or (Board[67]=Isval[6]) then begin
                ibon:=5
              end;
            end else begin
              if lsq=46 then begin ibon:=2 end;
            end;
          end else begin
            if mark[Nmove]>=0 then begin ibon:=5 end else begin ibon:=-5 end;
            if Board[nsq-10]=Myval[6] then begin ibon:=ibon-10 end;
            if Board[nsq+10]=Myval[6] then begin ibon:=ibon-10 end;
          end;
        end else begin
          if nsq-55=0 then begin
            if lsq-35=0 then begin ibon:=20;
              if (Board[64]=Isval[6]) or (Board[66]=Isval[6]) then begin
                ibon:=5
              end;
            end else begin
              if lsq=45 then begin ibon:=2 end;
            end;
          end else begin
            if (lsq=32) or (lsq=39) then begin ibon:=-5 end;
            if (lsq=51) or (lsq=36) then begin ibon:=10 end;
          end;
        end;
      end else begin
        if turnNo<9 then begin
          if (jt=4) and ( (nsq=42) or (nsq=49) ) then begin ibon:=-15 end;
          if (nsq=45) and (Board[35]=Myval[6])  then begin ibon:=-50 end;
          if (nsq=46) and (Board[36]=Myval[6])  then begin ibon:=-50 end;
          if (jt=3) and (lsq=27) then begin ibon:=ibon+2 end;
          if (jt=4) and (lsq=28) then begin ibon:=ibon+2 end;
        end;
      end;
      if turnNo>=9 then begin
        m2:=0;
        while True do begin
          Wmove(m2,jv2,lsq2,nsq2,kon2,ipt2,ifn2,kc2,nx2,ip2,mor2,0);
          if mor2<=0 then Break;
          ibon:=ibon+1;
        end;
        if (lsq=44) and (Board[34]=Myval[6]) then begin ibon:=ibon+5 end;
        if (lsq=47) and (Board[37]=Myval[6]) then begin ibon:=ibon+5 end;
        if (Ngame>0) and (jt=6) then begin
          ibon:=ibon+10;
          if nsq-lsq=20 then begin ibon:=ibon+5 end;
        end;
      end;
      mark[Nmove]:=mark[Nmove]+ibon
    end;
    Check(Nmove>0);
    for i:=1 to Nmove do begin
      jb:=-Jbig;
      for j:=i to Nmove do begin
        if mark[j]>=jb then begin ip:=j; jb:=mark[j] end;
      end;
      for k:=1 to 4 do begin
        inter:=Moves[i,k];
        Moves[i,k]:=Moves[ip,k];
        Moves[ip,k]:=inter
      end;
      mark[ip]:=mark[i]
    end;
  end;

  { Each nested procedure keeps the search bounds and reversible
    move state for one ply. The reduced depth is lifted after move 20
    or once fewer than 16 pieces remain. }
  procedure Tree(var mov,mate: Integer);
  var
    myking : Integer;
    isking : Integer;

    jab1,   jv1,lsq1,nsq1,kon1,nm,kas           ,ip1,mor1: Integer;
    jab2,m2,jv2,lsq2,nsq2,kon2,ipt2,ifn2,kc2,nx2,ip2,mor2: Integer;
    jab3,m3,jv3,lsq3,nsq3,kon3,ipt3,ifn3,kc3,nx3,ip3,mor3: Integer;
    jab4,m4,jv4,lsq4,nsq4,kon4,ipt4,ifn4,kc4,nx4,ip4,mor4: Integer;
    jab5,m5,jv5,lsq5,nsq5,kon5,ipt5,ifn5,kc5,nx5,ip5,mor5: Integer;
    jab6,m6,jv6,lsq6,nsq6,kon6,ipt6,ifn6,kc6,nx6,ip6,mor6: Integer;
    jab7,m7,jv7,lsq7,nsq7,kon7,ipt7,ifn7,kc7,nx7,ip7,mor7: Integer;

        ij,ik: Integer;

    procedure p7;
    begin
      while True do begin
        Wmove(m7,jv7,lsq7,nsq7,kon7,ipt7,ifn7,kc7,nx7,ip7,mor7,1);
        if mor7<=0 then Break;
        if Matbal>jab7 then begin jab7:=Matbal end;
        if jab7>=jab6  then begin mor7:=0 end;
      end;
    end;

    procedure p6;
    begin
      while True do begin
        Bmove(m6,jv6,lsq6,nsq6,kon6,ipt6,ifn6,kc6,nx6,ip6,mor6,1);
        if mor6<=0 then Break;
        if kon6=myking then begin
          jab6:=-Jbig
        end else begin
          jab7:=jab5; m7:=0;
          if Matbal>jab7 then begin jab7:=Matbal end;
          if jab7<jab6 then begin
            p7;
            if mor7<0 then begin jab6:=jab7 end;
          end;
        end;
        if jab6<=jab5 then begin mor6:=0 end;
      end;
    end;

    procedure p5;
    begin
      while True do begin
        Wmove(m5,jv5,lsq5,nsq5,kon5,ipt5,ifn5,kc5,nx5,ip5,mor5,1);
        if mor5<=0 then Break;
        if Lev<=0 then begin
          if (Matbal-jab5)>0 then begin jab5:=Matbal end;
        end else begin
          if kon5=isking then begin
            jab5:=Jbig
          end else begin
            jab6:=jab4; m6:=0;
            if Matbal<jab6 then begin jab6:=Matbal end;
            if jab6>jab5  then begin
              p6;
              if mor6<0 then begin jab5:=jab6 end;
            end;
          end;
        end;
        if jab5>=jab4 then begin mor5:=0 end;
      end;
    end;

    procedure p4;
    begin
      while True do begin
        Bmove(m4,jv4,lsq4,nsq4,kon4,ipt4,ifn4,kc4,nx4,ip4,mor4,1);
        if mor4<=0 then Break;
        if kon4=myking then begin
           jab4:=-Jbig
        end else begin
          jab5:=jab3; m5:=0;
          if Matbal>jab5 then begin jab5:=Matbal end;
          if jab5<jab4 then begin
            p5;
            if mor5<0 then begin jab4:=jab5 end
          end;
        end;
        if jab4<=jab3 then begin mor4:=0 end;
      end
    end;

    procedure p3;
    begin
      while True do begin
        Wmove(m3,jv3,lsq3,nsq3,kon3,ipt3,ifn3,kc3,nx3,ip3,mor3,0);
        if mor3<=0 then Break;
        if kon3=isking then begin
          mor3:=0; ik:=m3
        end else begin
          jab4:=jab2; m4:=0;
          if Matbal<jab4 then begin jab4:=Matbal end;
          if jab4>jab3 then begin
            p4;
            if mor4<0 then begin jab3:=jab4; ik:=m3 end;
          end;
          if jab3>=jab2 then begin mor3:=0 end;
        end;
      end
    end;

    procedure p2;
      var in3,in4: Integer;
    begin
      while True do begin
        Bmove(m2,jv2,lsq2,nsq2,kon2,ipt2,ifn2,kc2,nx2,ip2,mor2,0);
        if mor2<=0 then Break;
        if kon2=myking then begin
          mor2:=0; ij:=m2
        end else begin
          jab3:=jab1; m3:=0;
          p3;
          if mor3<0 then begin jab2:=jab3; ij:=m2 end;
          in3:=Mypce[ik]; in4:=Mytype[ik];
          while ik<>1 do begin
            Mypce[ik]:=Mypce[ik-1]; Mytype[ik]:=Mytype[ik-1];
            ik:=ik-1;
          end;
          Mypce[1]:=in3; Mytype[1]:=in4;
          if jab2<=jab1 then begin mor2:=0 end;
        end;
      end;
    end;

    var in1,in2: Integer;

  begin
    ij:=1;  mor1:=1;
    ik:=1;  mate:=0;
    nm:=0;  jab1:=-Jvbig;
    myking:=Myval[5];
    isking:=Isval[5];
    while True do begin
      Fmove(jv1,lsq1,nsq1,kon1,nm,kas,ip1,mor1);
      if mor1<=0 then begin
        if jab1=-Jvbig then begin mate:=+1 end;
        if jab1= Jvbig then begin mate:=-1 end;
        Exit
      end;
      jab2:=Jvbig;
      m2:=0;
      p2;
      if mor2<0 then begin jab1:=jab2; mov:=nm end;
      in1:=Ispce[ij]; in2:=Istype[ij];
      while ij<>1 do begin
        Ispce[ij]:=Ispce[ij-1]; Istype[ij]:=Istype[ij-1];
        ij:=ij-1
      end;
      Ispce[1]:=in1; Istype[1]:=in2;
    end;
  end;

  procedure Mygo(var lsq,nsq,kapt,mov,kastle,iprom,keck: Integer);
  var ij,man: Integer;
     lsq2,nsq2: Integer;
     kon1,kon2: Integer;
    ifn,ipt,jv: Integer;
      kc,nx,ip: Integer;
          more: Integer;

        i,zero: Integer;
  begin
    zero:=0;
    Fmove(jv,lsq,nsq,kon1,mov,kastle,iprom,zero);
    man:=0;      kapt:=0;     keck:=0;
    while True do begin
      Wmove(man,jv,lsq2,nsq2,kon2,ipt,ifn,kc,nx,ip,more,1);
      if more<=0       then begin Break    end;
      if kon2=Isval[5] then begin keck:=1 end;
    end;
    if kastle<>0 then begin Myqn:=0; Mykg:=0; Exit end;
    if lsq=22 then begin Myqn:=0 end;
    if lsq=29 then begin Mykg:=0 end;
    if lsq=26 then begin Myqn:=0; Mykg:=0 end;
    if kon1>=0 then Exit;

    if nsq=92 then begin Isqn:=0 end;
    if nsq=99 then begin Iskg:=0 end;
    ij:=0; kapt:=1;
    Check(Ismen>0);
    for i:=1 to Ismen do begin
      ij:=ij+1;
      if Ispce[i]=nsq then begin
        ij:=ij-1;
      end else begin
        Ispce[ij]:=Ispce[i]; Istype[ij]:=Istype[i]
      end;
    end;
    Ismen:=Ismen-1
  end;

  procedure Isgo(var lsq,nsq,illeg,kastle,illcas,iprom,keck: Integer);
  var ij,lsq1,nsq1: Integer;
         lsq2,nsq2: Integer;
         kon1,kon2: Integer;
        m1,jv1,jv2: Integer;
        m2,nx1,nx2: Integer;
       ifn,ipt,ip2: Integer;
           more,kc: Integer;

        i: Integer;
  begin
    keck:=0; illeg:=-1; illcas:=0;
    if kastle<>0 then begin
      Iscas(kastle,illcas);
      if illcas>0 then Exit;
      Isqn:=0; Iskg:=0;
    end else begin
      m1:=0;
      repeat
        repeat
          Bmove(m1,jv1,lsq1,nsq1,kon1,ipt,ifn,kc,nx1,iprom,more,0);
          if more=0 then begin illeg:=0; Exit end;
          if more<0 then begin illeg:=1; Exit end;
        until (lsq1=lsq) and (nsq1=nsq);
        m2:=0;
        while True do begin
          Wmove(m2,jv2,lsq2,nsq2,kon2,ipt,ifn,kc,nx2,ip2,more,1);
          if more<=0 then Break;
          if more>0 then begin
            if kon2=Isval[5] then begin more:=0 end;
          end;
        end;
      until more<0;
    end;
    m2:=0;
    repeat
      Bmove(m2,jv2,lsq2,nsq2,kon2,ipt,ifn,kc,nx2,ip2,more,1);
      if more>0 then begin
        if kon2=Myval[5] then begin keck:=1 end;
      end;
    until more<=0;
    if kastle<>0 then Exit;
    if lsq=92   then begin Isqn:=0 end;
    if lsq=99   then begin Iskg:=0 end;
    if lsq=96   then begin Isqn:=0; Iskg:=0 end;
    if kon1<=0  then Exit;
    if nsq=22   then begin Myqn:=0 end;
    if nsq=29   then begin Mykg:=0 end;
    ij:=0;
    Check(Mymen<>0);
    for i:=1 to Mymen do begin
      ij:=ij+1;
      if Mypce[i]=nsq then begin
        ij:=ij-1
      end else begin
        Mypce[ij]:=Mypce[i]; Mytype[ij]:=Mytype[i]
      end;
    end;
    Mymen:=Mymen-1
  end;

  var
      keck: Integer;
      turnNo: Integer;
     color: Integer;
       mov: Integer;
      mate: Integer;
     lsq,nsq,kapt,kastle,iprom: Integer;
     illeg,illcas: Integer;

  function Find_man(val: Integer): Integer;
    var man: Integer;
  begin
    if val=0 then Exit(0);
    man:=1;
    while (man<=6) and (val<>Myval[man]) do begin Inc(man) end;
    if man<=6 then Exit(man);
    man:=-1;
    while (man>=-6) and (val<>Isval[-man]) do begin Dec(man) end;
    if man<-6 then Exit(0);
    Exit(man)
  end;

  var line,col: Integer;
